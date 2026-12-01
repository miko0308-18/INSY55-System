<?php
declare(strict_types=1);

require_once __DIR__ . '/../../includes/auth_check.php';

$pageTitle = page_title(__('Inventory'));
$q = trim((string) get('q', ''));
$status = (string) get('status', 'Active');
$filter = (string) get('filter', '');
$categoryId = max(0, (int) get('category_id', 0));
$admin = is_admin();

$statuses = ['Active', 'Inactive', 'Archived', 'Deleted', 'all'];
if (!in_array($status, $statuses, true)) {
    $status = 'Active';
}
if (!in_array($filter, ['', 'low', 'out'], true)) {
    $filter = '';
}

$conditions = [];
$filterParams = [];
if ($status !== 'all') {
    $conditions[] = 'p.status = ?';
    $filterParams[] = $status;
}
if ($filter === 'low') {
    $conditions[] = 'p.stock_quantity > 0 AND p.stock_quantity <= p.min_stock_level';
} elseif ($filter === 'out') {
    $conditions[] = 'p.stock_quantity <= 0';
}
if ($categoryId > 0) {
    $conditions[] = 'p.category_id = ?';
    $filterParams[] = $categoryId;
}
$filterSql = $conditions ? ' AND ' . implode(' AND ', $conditions) : '';

$sql = "SELECT p.*, c.name AS category_name
        FROM products p
        LEFT JOIN product_categories c ON c.id = p.category_id
        WHERE 1=1" . $filterSql;
$params = $filterParams;
if ($q !== '') {
    $sql .= ' AND (p.name LIKE ? OR p.meat_type LIKE ? OR p.barcode LIKE ? OR c.name LIKE ?)';
    $like = '%' . $q . '%';
    array_push($params, $like, $like, $like, $like);
}
$sql .= ' ORDER BY p.name ASC';

$stmt = db()->prepare($sql);
$stmt->execute($params);
$products = $stmt->fetchAll();

$suggestionStmt = db()->prepare(
    'SELECT DISTINCT p.name
     FROM products p
     LEFT JOIN product_categories c ON c.id = p.category_id
     WHERE 1=1' . $filterSql . '
     ORDER BY p.name ASC'
);
$suggestionStmt->execute($filterParams);
$productSuggestions = $suggestionStmt->fetchAll(PDO::FETCH_COLUMN);

$categories = db()->query(
    'SELECT c.id, c.name
     FROM product_categories c
     WHERE EXISTS (SELECT 1 FROM products p WHERE p.category_id = c.id)
     ORDER BY c.name ASC'
)->fetchAll();

require __DIR__ . '/../../includes/header.php';
?>
<div class="page-header">
    <div>
        <h1><?= e(__('Inventory')) ?></h1>
        <p class="subtitle">Products and stock levels</p>
    </div>
    <div class="d-flex gap-2">
        <?php if ($admin): ?>
            <a href="<?= e(base_url('modules/inventory/form.php')) ?>" class="btn btn-primary"><i class="bi bi-plus-lg"></i> <?= e(__('Add Product')) ?></a>
        <?php endif; ?>
    </div>
</div>

<div class="card mb-3">
    <div class="card-body">
        <form class="row g-2" method="get">
            <div class="col-md-5">
                <div class="position-relative product-autocomplete">
                    <input type="search" name="q" class="form-control inventory-product-search" autocomplete="off" aria-label="<?= e(__('Search product...')) ?>" placeholder="<?= e(__('Search product...')) ?>" value="<?= e($q) ?>">
                    <div class="list-group product-suggestions" role="listbox" hidden>
                    <?php foreach ($productSuggestions as $suggestion): ?>
                        <button type="button" class="list-group-item list-group-item-action product-suggestion" role="option" aria-selected="false" tabindex="-1"><?= e($suggestion) ?></button>
                    <?php endforeach; ?>
                        <div class="list-group-item text-muted product-suggestions-empty" role="option" aria-disabled="true" hidden>No matching products.</div>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <select name="filter" class="form-select">
                    <option value=""><?= e(__('All stock states')) ?></option>
                    <option value="low" <?= $filter === 'low' ? 'selected' : '' ?>><?= e(__('Low Stock Items')) ?></option>
                    <option value="out" <?= $filter === 'out' ? 'selected' : '' ?>><?= e(__('Out of Stock')) ?></option>
                </select>
            </div>
            <div class="col-md-2">
                <select name="category_id" class="form-select" aria-label="<?= e(__('Category')) ?>">
                    <option value="0"><?= e(__('All categories')) ?></option>
                    <?php foreach ($categories as $category): ?>
                        <option value="<?= (int) $category['id'] ?>" <?= $categoryId === (int) $category['id'] ? 'selected' : '' ?>><?= e($category['name']) ?></option>
                    <?php endforeach; ?>
                </select>
            </div>
            <div class="col-md-2">
                <button class="btn btn-outline-secondary btn-invert-hover w-100" type="submit"><?= e(__('Search')) ?></button>
            </div>
        </form>
    </div>
</div>

<div class="card inventory-table-card">
    <div class="table-responsive inventory-table-container">
        <table class="table table-hover align-middle mb-0 inventory-products-table">
            <thead>
            <tr>
                <th>Product</th>
                <th>Category</th>
                <?php if ($admin): ?><th class="text-center"><?= e(__('Price')) ?></th><?php endif; ?>
                <th class="text-center"><?= e(__('Stock')) ?></th>
                <th class="text-center"><?= e(__('Actions')) ?></th>
            </tr>
            </thead>
            <tbody>
            <?php if (!$products): ?>
                <tr><td colspan="<?= $admin ? 5 : 4 ?>" class="text-muted p-3"><?= e(__('No records found.')) ?></td></tr>
            <?php else: foreach ($products as $p): ?>
                <?php $stockStatus = product_stock_status($p['stock_quantity'], $p['min_stock_level']); ?>
                <?php if ($stockStatus['level'] === 'healthy') $stockStatus['label'] = __('Good'); ?>
                <tr>
                    <td>
                        <div class="d-flex align-items-center gap-2">
                            <img src="<?= e(base_url($p['image_path'] ?: 'assets/images/placeholders/product-placeholder.svg')) ?>" width="36" height="36" alt="">
                            <div>
                                <div class="fw-semibold"><?= e($p['name']) ?></div>
                            </div>
                        </div>
                    </td>
                    <td><?= e((string) $p['category_name']) ?></td>
                    <?php if ($admin): ?><td class="text-center"><?= e(money($p['price'])) ?> / <?= e($p['unit']) ?></td><?php endif; ?>
                    <td class="text-center">
                        <span class="status-chip status-<?= e($stockStatus['level']) ?>">
                            <i class="bi <?= e($stockStatus['icon']) ?>" aria-hidden="true"></i>
                            <?= e($stockStatus['label']) ?> · <?= e($p['stock_quantity']) ?> <?= e($p['unit']) ?>
                        </span>
                    </td>
                    <td class="text-nowrap text-center">
                        <?php if ($admin): ?>
                            <a class="btn btn-sm btn-outline-success btn-invert-hover" href="<?= e(base_url('modules/inventory/stock.php?id=' . $p['id'])) ?>"><?= e(__('Add Stock')) ?></a>
                            <a class="btn btn-sm btn-outline-warning btn-invert-hover" href="<?= e(base_url('modules/inventory/stock.php?id=' . $p['id'] . '&movement_type=out')) ?>"><?= e(__('Reduce Stock')) ?></a>
                            <a class="btn btn-sm btn-outline-primary btn-invert-hover" href="<?= e(base_url('modules/inventory/form.php?id=' . $p['id'])) ?>"><?= e(__('Edit')) ?></a>
                            <?php if ($p['status'] !== 'Archived'): ?>
                                <form class="d-inline" method="post" action="<?= e(base_url('modules/inventory/actions.php')) ?>">
                                    <?= csrf_field() ?>
                                    <input type="hidden" name="action" value="archive">
                                    <input type="hidden" name="id" value="<?= (int) $p['id'] ?>">
                                    <button class="btn btn-sm btn-outline-warning btn-invert-hover" data-confirm="Archive this product?"><?= e(__('Archive')) ?></button>
                                </form>
                            <?php else: ?>
                                <form class="d-inline" method="post" action="<?= e(base_url('modules/inventory/actions.php')) ?>">
                                    <?= csrf_field() ?>
                                    <input type="hidden" name="action" value="restore">
                                    <input type="hidden" name="id" value="<?= (int) $p['id'] ?>">
                                    <button class="btn btn-sm btn-outline-success btn-invert-hover"><?= e(__('Restore')) ?></button>
                                </form>
                            <?php endif; ?>
                            <form class="d-inline" method="post" action="<?= e(base_url('modules/inventory/actions.php')) ?>">
                                <?= csrf_field() ?>
                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="id" value="<?= (int) $p['id'] ?>">
                                <button class="btn btn-sm btn-outline-danger btn-invert-hover" data-confirm="Permanently delete this product?"><?= e(__('Delete')) ?></button>
                            </form>
                        <?php endif; ?>
                        <?php if (!$admin): ?>
                            <a class="btn btn-sm btn-outline-warning btn-invert-hover" href="<?= e(base_url('modules/inventory/stock.php?id=' . $p['id'])) ?>"><?= e(__('Reduce Stock')) ?></a>
                        <?php endif; ?>
                    </td>
                </tr>
            <?php endforeach; endif; ?>
            </tbody>
        </table>
    </div>
</div>
<?php require __DIR__ . '/../../includes/footer.php'; ?>
