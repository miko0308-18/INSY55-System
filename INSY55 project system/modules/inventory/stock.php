<?php
declare(strict_types=1);

require_once __DIR__ . '/../../includes/auth_check.php';
require_once __DIR__ . '/../../includes/product_units.php';

$admin = is_admin();
$id = (int) get('id', 0);
$movementType = (string) get('movement_type', $admin ? 'in' : 'out');
if (!$admin) {
    $movementType = 'out';
}
if (!in_array($movementType, ['in', 'out'], true)) {
    $movementType = 'in';
}

$pdo = db();
$stmt = $pdo->prepare("SELECT * FROM products WHERE id = ? AND status IN ('Active','Inactive') LIMIT 1");
$stmt->execute([$id]);
$product = $stmt->fetch();
if (!$product) {
    flash('error', 'Product not found.');
    redirect('modules/inventory/index.php');
}
$selectedUnit = (string) $product['unit'];

if (request_method() === 'POST') {
    require_csrf();
    $movementType = $admin ? (string) post('movement_type', 'in') : 'out';
    if (!in_array($movementType, ['in', 'out'], true)) {
        flash('error', 'Invalid stock adjustment.');
        redirect('modules/inventory/index.php');
    }

    $quantityInput = post('quantity', 0);
    $qty = is_scalar($quantityInput) && is_numeric((string) $quantityInput) ? (float) $quantityInput : 0.0;
    $unitInput = post('unit', $product['unit']);
    $selectedUnit = is_scalar($unitInput) ? trim((string) $unitInput) : '';
    $remarks = trim((string) post('remarks', 'Manual stock adjustment'));

    if ($qty <= 0) {
        flash('error', 'Quantity must be greater than zero.');
    } else {
        $pdo->beginTransaction();
        try {
            $lock = $pdo->prepare("SELECT name, unit, pieces_per_pack, tray_quantity, tray_unit, stock_quantity FROM products WHERE id = ? AND status IN ('Active','Inactive') FOR UPDATE");
            $lock->execute([$id]);
            $lockedProduct = $lock->fetch();
            if (!$lockedProduct) {
                throw new DomainException('Product not found.');
            }

            $stockQuantity = convert_product_quantity_to_stock_unit($lockedProduct, $selectedUnit, $qty);
            $before = (float) $lockedProduct['stock_quantity'];
            $change = $movementType === 'in' ? $stockQuantity : -$stockQuantity;
            if ($before + $change < -0.0001) {
                throw new DomainException('Cannot reduce stock below zero.');
            }
            $after = max(0, $before + $change);
            $pdo->prepare('UPDATE products SET stock_quantity = ?, updated_by = ?, updated_at = NOW() WHERE id = ?')
                ->execute([$after, current_user()['id'], $id]);
            $pdo->prepare(
                'INSERT INTO stock_movements (product_id, movement_type, quantity_change, quantity_before, quantity_after, reference_type, remarks, performed_by)
                 VALUES (?, ?, ?, ?, ?, ?, ?, ?)'
            )->execute([
                $id,
                $movementType === 'in' ? 'stock_in' : 'stock_out',
                $change,
                $before,
                $after,
                'manual',
                $remarks,
                current_user()['id'],
            ]);
            $pdo->commit();
            $activity = $movementType === 'in' ? 'stock_in' : 'stock_out';
            $description = ($movementType === 'in' ? 'Added stock to ' : 'Reduced stock from ') . $lockedProduct['name'];
            log_activity($activity, 'inventory', $description, 'product', $id, ['before' => $before], ['after' => $after, 'qty' => $stockQuantity, 'entered_qty' => $qty, 'unit' => $selectedUnit]);
            try {
                check_inventory_alerts();
            } catch (Throwable $e) {
                error_log('Unable to generate inventory alerts after stock adjustment: ' . $e->getMessage());
            }
            flash('success', $movementType === 'in' ? 'Stock added successfully.' : 'Stock reduced successfully.');
            redirect('modules/inventory/index.php');
        } catch (DomainException $e) {
            if ($pdo->inTransaction()) {
                $pdo->rollBack();
            }
            flash('error', $e->getMessage());
        } catch (Throwable $e) {
            if ($pdo->inTransaction()) {
                $pdo->rollBack();
            }
            flash('error', 'Failed to adjust stock.');
        }
    }
}

$pageHeading = $movementType === 'in' ? __('Add Stock') : __('Reduce Stock');
$pageTitle = page_title($pageHeading);
require __DIR__ . '/../../includes/header.php';
?>
<div class="page-header">
    <div>
        <h1><?= e($pageHeading) ?></h1>
        <p class="subtitle"><?= e($product['name']) ?> · current <?= e($product['stock_quantity'] . ' ' . $product['unit']) ?></p>
    </div>
    <a class="btn btn-outline-secondary" href="<?= e(base_url('modules/inventory/index.php')) ?>"><?= e(__('Cancel')) ?></a>
</div>

<div class="card" style="max-width:520px">
    <div class="card-body">
        <form method="post">
            <?= csrf_field() ?>
            <?php if ($admin): ?>
                <div class="mb-3">
                    <label class="form-label" for="movementType">Adjustment</label>
                    <select class="form-select" id="movementType" name="movement_type">
                        <option value="in" <?= $movementType === 'in' ? 'selected' : '' ?>><?= e(__('Add Stock')) ?></option>
                        <option value="out" <?= $movementType === 'out' ? 'selected' : '' ?>><?= e(__('Reduce Stock')) ?></option>
                    </select>
                </div>
            <?php endif; ?>
            <div class="mb-3">
                <label class="form-label" for="quantity">Quantity</label>
                <div class="input-group">
                    <input type="number" step="0.001" min="0.001" name="quantity" id="quantity" class="form-control" required>
                    <select name="unit" id="unit" class="form-select" aria-label="Quantity unit">
                        <?php foreach (product_unit_conversion_factors($product) as $unit => $factor): ?>
                            <option value="<?= e($unit) ?>" <?= $selectedUnit === $unit ? 'selected' : '' ?>><?= e($unit) ?></option>
                        <?php endforeach; ?>
                    </select>
                </div>
            </div>
            <div class="mb-3">
                <label class="form-label" for="remarks">Remarks</label>
                <input type="text" name="remarks" id="remarks" class="form-control" value="Manual stock adjustment">
            </div>
            <button type="submit" class="btn btn-primary"><?= e(__('Save')) ?></button>
        </form>
    </div>
</div>
<?php require __DIR__ . '/../../includes/footer.php'; ?>
