<?php
declare(strict_types=1);

require_once __DIR__ . '/../../includes/auth_check.php';
require_admin();

$pageTitle = page_title(__('Analytics'));

$from = (string) get('from', date('Y-m-01'));
$to = (string) get('to', date('Y-m-d'));
$compareFrom = (string) get('compare_from', date('Y-m-01', strtotime('-1 month')));
$compareTo = (string) get('compare_to', date('Y-m-t', strtotime('-1 month')));
$group = (string) get('group', 'daily');
if (!in_array($group, ['daily', 'weekly', 'monthly'], true)) $group = 'daily';

function sales_aggregate(string $from, string $to, string $group): array {
    if ($group === 'monthly') {
        $expr = "DATE_FORMAT(sale_datetime, '%Y-%m')";
    } elseif ($group === 'weekly') {
        $expr = "YEARWEEK(sale_datetime, 1)";
    } else {
        $expr = "DATE(sale_datetime)";
    }
    $stmt = db()->prepare(
        "SELECT $expr AS label, COUNT(*) AS transactions, COALESCE(SUM(total_amount),0) AS total_sales
         FROM sales
         WHERE DATE(sale_datetime) BETWEEN ? AND ? AND status IN ('Completed','Edited')
         GROUP BY label ORDER BY label ASC"
    );
    $stmt->execute([$from, $to]);
    $rows = $stmt->fetchAll();
    $stmt2 = db()->prepare(
        "SELECT COUNT(*) AS transactions, COALESCE(SUM(total_amount),0) AS total_sales
         FROM sales WHERE DATE(sale_datetime) BETWEEN ? AND ? AND status IN ('Completed','Edited')"
    );
    $stmt2->execute([$from, $to]);
    $summary = $stmt2->fetch() ?: ['transactions' => 0, 'total_sales' => 0];
    return ['rows' => $rows, 'summary' => $summary];
}

$currentSales = sales_aggregate($from, $to, $group);
$previous = sales_aggregate($compareFrom, $compareTo, $group);

$topProductsStmt = db()->prepare(
    "SELECT si.product_name_snapshot AS name, si.meat_type_snapshot AS meat_type,
            COALESCE(si.stock_unit_snapshot, si.unit_snapshot) AS stock_unit,
            SUM(COALESCE(si.stock_quantity_snapshot, si.quantity)) AS qty_sold,
            SUM(si.line_subtotal) AS sales_amount
     FROM sale_items si
     INNER JOIN sales s ON s.id = si.sale_id
     WHERE DATE(s.sale_datetime) BETWEEN ? AND ? AND s.status IN ('Completed','Edited')
     GROUP BY si.product_name_snapshot, si.meat_type_snapshot, COALESCE(si.stock_unit_snapshot, si.unit_snapshot)
     ORDER BY qty_sold DESC, sales_amount DESC
     LIMIT 10"
);
$topProductsStmt->execute([$from, $to]);
$topProducts = $topProductsStmt->fetchAll();

$topCategoriesStmt = db()->prepare(
    "SELECT c.name AS category,
            COUNT(*) AS line_items, SUM(si.line_subtotal) AS sales_amount
     FROM sale_items si
     INNER JOIN sales s ON s.id = si.sale_id
     INNER JOIN products p ON p.id = si.product_id
     INNER JOIN product_categories c ON c.id = p.category_id
     WHERE DATE(s.sale_datetime) BETWEEN ? AND ? AND s.status IN ('Completed','Edited')
     GROUP BY c.id, c.name
     ORDER BY sales_amount DESC
     LIMIT 10"
);
$topCategoriesStmt->execute([$from, $to]);
$topCategories = $topCategoriesStmt->fetchAll();
$topProductLabels = array_map(
    static fn (array $product): string => $product['name'] . ' (' . $product['stock_unit'] . ')',
    $topProducts
);

$lowStock = db()->query(
    "SELECT name, stock_quantity, min_stock_level, unit
     FROM products WHERE status='Active' AND stock_quantity > 0 AND stock_quantity <= min_stock_level
     ORDER BY stock_quantity ASC LIMIT 10"
)->fetchAll();

$inventoryValue = db()->query(
    "SELECT COALESCE(SUM(price * stock_quantity),0) AS total_value,
            COALESCE(SUM(stock_quantity),0) AS total_units,
            COUNT(*) AS active_products
     FROM products WHERE status='Active'"
)->fetch() ?: [];

$salesSummary = $currentSales['summary'];
$prevSummary = $previous['summary'];
$deltaSales = (float)$salesSummary['total_sales'] - (float)$prevSummary['total_sales'];
$deltaTx = (int)$salesSummary['transactions'] - (int)$prevSummary['transactions'];

require __DIR__ . '/../../includes/header.php';
?>
<div class="page-header">
    <div>
        <h1><?= e(__('Analytics')) ?></h1>
        <p class="subtitle"><?= e(__('Descriptive analytics')) ?></p>
    </div>
</div>

<div class="card mb-3">
    <div class="card-body">
        <h2 class="h6 mb-3"><?= e(__('Period Comparison')) ?></h2>
        <form method="get" class="row g-2 align-items-end">
            <div class="col-md-2">
                <label class="form-label"><?= e(__('Current from')) ?></label>
                <input type="date" name="from" class="form-control" value="<?= e($from) ?>" required>
            </div>
            <div class="col-md-2">
                <label class="form-label"><?= e(__('Current to')) ?></label>
                <input type="date" name="to" class="form-control" value="<?= e($to) ?>" required>
            </div>
            <div class="col-md-2">
                <label class="form-label"><?= e(__('Previous from')) ?></label>
                <input type="date" name="compare_from" class="form-control" value="<?= e($compareFrom) ?>" required>
            </div>
            <div class="col-md-2">
                <label class="form-label"><?= e(__('Previous to')) ?></label>
                <input type="date" name="compare_to" class="form-control" value="<?= e($compareTo) ?>" required>
            </div>
            <div class="col-md-2">
                <label class="form-label"><?= e(__('Grouping')) ?></label>
                <select name="group" class="form-select">
                    <option value="daily" <?= $group==='daily'?'selected':'' ?>><?= e(__('Daily')) ?></option>
                    <option value="weekly" <?= $group==='weekly'?'selected':'' ?>><?= e(__('Weekly')) ?></option>
                    <option value="monthly" <?= $group==='monthly'?'selected':'' ?>><?= e(__('Monthly')) ?></option>
                </select>
            </div>
            <div class="col-md-2">
                <button type="submit" class="btn btn-primary w-100">Apply</button>
            </div>
        </form>
    </div>
</div>

<div class="row g-3 mb-3">
    <div class="col-md-3"><div class="card"><div class="card-body"><div class="text-muted small"><?= e(__('Current Period Sales')) ?></div><div class="h4 mb-0"><?= e(money($salesSummary['total_sales'])) ?></div><div class="small <?= $deltaSales>=0?'text-success':'text-danger' ?>">Δ <?= e(money($deltaSales)) ?> <?= e(__('vs previous')) ?></div></div></div></div>
    <div class="col-md-3"><div class="card"><div class="card-body"><div class="text-muted small"><?= e(__('Current Period Transactions')) ?></div><div class="h4 mb-0"><?= (int)$salesSummary['transactions'] ?></div><div class="small <?= $deltaTx>=0?'text-success':'text-danger' ?>">Δ <?= $deltaTx ?> <?= e(__('vs previous')) ?></div></div></div></div>
    <div class="col-md-3"><div class="card"><div class="card-body"><div class="text-muted small">Inventory Value</div><div class="h4 mb-0"><?= e(money($inventoryValue['total_value'] ?? 0)) ?></div><div class="small text-muted"><?= (int)($inventoryValue['active_products'] ?? 0) ?> active products</div></div></div></div>
    <div class="col-md-3"><div class="card"><div class="card-body"><div class="text-muted small"><?= e(__('Previous Period Sales')) ?></div><div class="h4 mb-0"><?= e(money($prevSummary['total_sales'])) ?></div><div class="small text-muted"><?= (int)$prevSummary['transactions'] ?> <?= e(__('Transactions')) ?></div></div></div></div>
</div>

<div class="row g-3 mb-3">
    <div class="col-lg-8">
        <div class="card h-100"><div class="card-body">
            <h2 class="h6">Sales trend over time (<?= e($group) ?>)</h2>
            <canvas id="trendChart" height="100"></canvas>
        </div></div>
    </div>
    <div class="col-lg-4">
        <div class="card h-100"><div class="card-body">
            <h2 class="h6 mb-1"><?= e(__('Period Comparison')) ?></h2>
            <p class="small text-muted mb-2"><?= e(__('Descriptive analytics')) ?></p>
            <canvas id="compareChart" height="180"></canvas>
            <p class="small text-muted mt-2 mb-0">Current: <?= e($from) ?>–<?= e($to) ?><br>Previous: <?= e($compareFrom) ?>–<?= e($compareTo) ?></p>
        </div></div>
    </div>
</div>

<div class="row g-3 mb-3">
    <div class="col-lg-6">
        <div class="card h-100"><div class="card-body">
            <h2 class="h6">Top-selling meats/products</h2>
            <canvas id="topProductsChart" height="140"></canvas>
            <div class="table-responsive mt-2">
                <table class="table table-sm table-hover mb-0"><thead><tr><th>Product</th><th>Type</th><th>Qty</th><th>Unit</th><th>Sales</th></tr></thead><tbody>
                <?php foreach ($topProducts as $p): ?>
                    <tr><td><?= e($p['name']) ?></td><td><?= e((string)$p['meat_type']) ?></td><td><?= e((string)$p['qty_sold']) ?></td><td><?= e($p['stock_unit']) ?></td><td><?= e(money($p['sales_amount'])) ?></td></tr>
                <?php endforeach; if(!$topProducts): ?><tr><td colspan="5" class="text-muted">No data.</td></tr><?php endif; ?>
                </tbody></table>
            </div>
        </div></div>
    </div>
    <div class="col-lg-6">
        <div class="card h-100"><div class="card-body">
            <h2 class="h6">Best-selling categories</h2>
            <canvas id="categoriesChart" height="140"></canvas>
            <div class="table-responsive mt-2">
                <table class="table table-sm table-hover mb-0"><thead><tr><th>Category</th><th>Line items</th><th>Sales</th></tr></thead><tbody>
                <?php foreach ($topCategories as $c): ?>
                    <tr><td><?= e($c['category']) ?></td><td><?= (int) $c['line_items'] ?></td><td><?= e(money($c['sales_amount'])) ?></td></tr>
                <?php endforeach; if(!$topCategories): ?><tr><td colspan="3" class="text-muted">No data.</td></tr><?php endif; ?>
                </tbody></table>
            </div>
        </div></div>
    </div>
</div>

<div class="card">
    <div class="card-body">
        <h2 class="h6">Low-stock products</h2>
        <div class="table-responsive">
            <table class="table table-sm table-hover mb-0"><thead><tr><th>Product</th><th>Stock</th><th>Min</th><th>Unit</th></tr></thead><tbody>
            <?php foreach ($lowStock as $p): ?>
                <tr><td><?= e($p['name']) ?></td><td><?= e((string)$p['stock_quantity']) ?></td><td><?= e((string)$p['min_stock_level']) ?></td><td><?= e($p['unit']) ?></td></tr>
            <?php endforeach; if(!$lowStock): ?><tr><td colspan="4" class="text-muted">No low-stock items.</td></tr><?php endif; ?>
            </tbody></table>
        </div>
    </div>
</div>

<script>
(function(){
  document.addEventListener('DOMContentLoaded', function () {
    if (typeof Chart === 'undefined') return;
    const orange = '#e67e22';
    const orangeSoft = 'rgba(230,126,34,0.18)';
    const trend = document.getElementById('trendChart');
    if (trend) {
      new Chart(trend, {
        type: 'line',
        data: {
          labels: <?= json_encode(array_column($currentSales['rows'], 'label')) ?>,
          datasets: [{ label: 'Total Sales', data: <?= json_encode(array_map('floatval', array_column($currentSales['rows'], 'total_sales'))) ?>, borderColor: orange, backgroundColor: orangeSoft, fill: true, tension: 0.25 }]
        },
        options: { responsive: true }
      });
    }
    const cmp = document.getElementById('compareChart');
    if (cmp) {
      new Chart(cmp, {
        type: 'bar',
        data: {
          labels: ['Total Sales'],
          datasets: [
            { label: <?= json_encode(__('Current')) ?>, data: [<?= (float)$salesSummary['total_sales'] ?>], backgroundColor: orange },
            { label: <?= json_encode(__('Previous')) ?>, data: [<?= (float)$prevSummary['total_sales'] ?>], backgroundColor: '#95a5a6' }
          ]
        },
        options: { responsive: true }
      });
    }
    const top = document.getElementById('topProductsChart');
    if (top) {
      new Chart(top, {
        type: 'bar',
        data: {
          labels: <?= json_encode($topProductLabels, JSON_THROW_ON_ERROR) ?>,
          datasets: [{ label: 'Qty sold', data: <?= json_encode(array_map('floatval', array_column($topProducts, 'qty_sold'))) ?>, backgroundColor: orange }]
        },
        options: {
          indexAxis: 'y',
          responsive: true,
          plugins: {
            legend: {
              onClick: null,
              onHover: null
            }
          }
        }
      });
    }
    const cat = document.getElementById('categoriesChart');
    if (cat) {
      new Chart(cat, {
        type: 'doughnut',
        data: {
          labels: <?= json_encode(array_column($topCategories, 'category')) ?>,
          datasets: [{ data: <?= json_encode(array_map('floatval', array_column($topCategories, 'sales_amount'))) ?>, backgroundColor: ['#e67e22','#d35400','#f39c12','#95a5a6','#7f8c8d','#34495e','#e74c3c','#2ecc71','#3498db','#9b59b6'] }]
        },
        options: {
          responsive: true,
          plugins: {
            tooltip: {
              callbacks: {
                label: function (context) {
                  const value = Number(context.parsed) || 0;
                  const total = context.dataset.data.reduce(function (sum, item) {
                    return sum + (Number(item) || 0);
                  }, 0);
                  const percentage = total > 0 ? ((value / total) * 100).toFixed(1) : '0.0';
                  const amount = '₱' + value.toLocaleString('en-PH', {
                    minimumFractionDigits: 2,
                    maximumFractionDigits: 2
                  });
                  return amount + ' (' + percentage + '%)';
                }
              }
            }
          }
        }
      });
    }
  });
})();
</script>
<?php require __DIR__ . '/../../includes/footer.php'; ?>
