<?php
declare(strict_types=1);

require_once __DIR__ . '/../../includes/auth_check.php';
require_once __DIR__ . '/../../includes/product_units.php';
require_admin();

$id = (int) get('id', 0);
$isEdit = $id > 0;
$pageTitle = page_title($isEdit ? 'Edit Product' : __('Add Product'));
$pdo = db();
$categories = $pdo->query("SELECT id, name FROM product_categories WHERE status='Active' ORDER BY name")->fetchAll();

$product = [
    'category_id' => '',
    'name' => '',
    'meat_type' => '',
    'description' => '',
    'price' => '0.00',
    'unit' => 'kg',
    'pieces_per_pack' => '',
    'tray_quantity' => '',
    'tray_unit' => '',
    'stock_quantity' => '0',
    'min_stock_level' => (string) DEFAULT_MIN_STOCK_LEVEL,
    'barcode' => '',
    'supplier' => '',
    'status' => 'Active',
    'image_path' => 'assets/images/placeholders/product-placeholder.svg',
];
$editableFields = [
    'category_id',
    'name',
    'meat_type',
    'description',
    'price',
    'unit',
    'pieces_per_pack',
    'tray_quantity',
    'tray_unit',
    'min_stock_level',
    'image_path',
    'barcode',
    'supplier',
    'status',
];
$editSnapshotToken = '';

if ($isEdit) {
    $stmt = $pdo->prepare('SELECT * FROM products WHERE id = ? LIMIT 1');
    $stmt->execute([$id]);
    $found = $stmt->fetch();
    if (!$found) {
        flash('error', 'Product not found.');
        redirect('modules/inventory/index.php');
    }
    $product = $found;
}

if ($isEdit && request_method() !== 'POST') {
    if (!isset($_SESSION['product_edit_snapshots']) || !is_array($_SESSION['product_edit_snapshots'])) {
        $_SESSION['product_edit_snapshots'] = [];
    }
    $snapshotStore = &$_SESSION['product_edit_snapshots'];
    foreach ($snapshotStore as $token => $entry) {
        if (!is_array($entry) || !isset($entry['opened_at']) || time() - (int) $entry['opened_at'] > 86400) {
            unset($snapshotStore[$token]);
        }
    }
    $editSnapshotToken = bin2hex(random_bytes(16));
    $snapshotFields = [];
    foreach ($editableFields as $field) {
        $snapshotFields[$field] = $product[$field] ?? null;
    }
    $snapshotStore[$editSnapshotToken] = [
        'product_id' => $id,
        'opened_at' => time(),
        'fields' => $snapshotFields,
    ];
}

if (request_method() === 'POST') {
    require_csrf();
    if ($isEdit) {
        $editSnapshotToken = (string) post('edit_snapshot_token', '');
        $snapshot = $_SESSION['product_edit_snapshots'][$editSnapshotToken] ?? null;
        if (
            !is_array($snapshot)
            || (int) ($snapshot['product_id'] ?? 0) !== $id
            || !is_array($snapshot['fields'] ?? null)
        ) {
            flash('error', 'This edit form has expired. Reload the product and review the latest values before saving.');
            redirect('modules/inventory/form.php?id=' . $id);
        }
    }

    $selectedCategory = null;
    $categoryId = (int) post('category_id', 0);
    foreach ($categories as $category) {
        if ((int) $category['id'] === $categoryId) {
            $selectedCategory = $category;
            break;
        }
    }

    $data = [
        'category_id' => $selectedCategory ? (int) $selectedCategory['id'] : null,
        'name' => trim((string) post('name')),
        'meat_type' => $selectedCategory['name'] ?? '',
        'description' => trim((string) post('description')),
        'price' => (float) post('price', 0),
        'unit' => $isEdit ? (string) $product['unit'] : (string) post('unit', 'kg'),
        'pieces_per_pack' => null,
        'tray_quantity' => null,
        'tray_unit' => null,
        'stock_quantity' => (float) post('stock_quantity', 0),
        'min_stock_level' => (float) post('min_stock_level', DEFAULT_MIN_STOCK_LEVEL),
        'barcode' => trim((string) post('barcode')) ?: null,
        'supplier' => trim((string) post('supplier')) ?: null,
        'status' => (string) post('status', 'Active'),
    ];

    $errors = [];
    if ($data['name'] === '') $errors[] = 'Product name is required.';
    if ($selectedCategory === null) $errors[] = 'Please select a valid product category.';
    if ($data['price'] < 0) $errors[] = 'Price cannot be negative.';
    if ($data['stock_quantity'] < 0) $errors[] = 'Stock cannot be negative.';
    if (!in_array($data['unit'], PRODUCT_UNITS, true)) {
        $errors[] = 'Please select a valid stock unit.';
        $data['unit'] = 'kg';
    }

    $piecesPerPackValue = post('pieces_per_pack', '');
    $trayQuantityValue = post('tray_quantity', '');
    $trayUnitValue = post('tray_unit', '');
    if (!is_scalar($piecesPerPackValue) || !is_scalar($trayQuantityValue) || !is_scalar($trayUnitValue)) {
        $errors[] = 'Packaging conversion settings are invalid.';
    }
    $piecesPerPackInput = is_scalar($piecesPerPackValue) ? trim((string) $piecesPerPackValue) : '';
    if ($data['unit'] !== 'kg' && $piecesPerPackInput !== '') {
        $piecesPerPack = filter_var($piecesPerPackInput, FILTER_VALIDATE_INT);
        if ($piecesPerPack === false || $piecesPerPack < 1) {
            $errors[] = 'Pieces per pack must be a whole number greater than zero.';
        } else {
            $data['pieces_per_pack'] = $piecesPerPack;
        }
    }

    $trayQuantityInput = is_scalar($trayQuantityValue) ? trim((string) $trayQuantityValue) : '';
    $trayUnitInput = is_scalar($trayUnitValue) ? trim((string) $trayUnitValue) : '';
    if ($trayQuantityInput !== '') {
        if (
            !preg_match('/^\d+(?:\.\d{1,3})?$/', $trayQuantityInput)
            || !is_finite((float) $trayQuantityInput)
            || (float) $trayQuantityInput <= 0
            || (float) $trayQuantityInput > 999999999.999
        ) {
            $errors[] = 'Tray contents must be a positive number with up to 3 decimal places.';
        } else {
            $data['tray_quantity'] = (float) $trayQuantityInput;
        }

        $allowedTrayUnits = $data['unit'] === 'kg'
            ? ['kg']
            : ($data['unit'] === 'tray' ? ['kg', 'piece', 'pack'] : ['piece', 'pack']);
        if (!in_array($trayUnitInput, $allowedTrayUnits, true)) {
            $errors[] = 'Please select a compatible unit for the tray contents.';
        } else {
            $data['tray_unit'] = $trayUnitInput;
        }
        if (
            in_array($data['tray_unit'], ['piece', 'pack'], true)
            && $data['tray_quantity'] !== null
            && floor($data['tray_quantity']) !== $data['tray_quantity']
        ) {
            $errors[] = 'Tray contents measured in pieces or packs must be a whole number.';
        }

        if (
            $data['tray_unit'] === 'pack'
            && in_array($data['unit'], ['piece', 'tray'], true)
            && $data['pieces_per_pack'] === null
        ) {
            $errors[] = 'Set the pieces per pack before using packs in this tray conversion.';
        }
        if ($data['unit'] === 'pack' && $data['tray_unit'] === 'piece' && $data['pieces_per_pack'] === null) {
            $errors[] = 'Set the pieces per pack before using pieces in this tray conversion.';
        }
        if ($data['unit'] === 'tray' && $data['tray_unit'] === 'kg' && $data['pieces_per_pack'] !== null) {
            $errors[] = 'A tray measured in kilograms cannot also use piece-per-pack settings.';
        }
    }
    if (!$isEdit && empty($_FILES['image']['name'])) $errors[] = 'Product image is required.';

    $imagePath = $product['image_path'] ?? 'assets/images/placeholders/product-placeholder.svg';
    $uploadedImagePath = null;
    if (!empty($_FILES['image']['name'])) {
        if ($_FILES['image']['error'] !== UPLOAD_ERR_OK) {
            $errors[] = 'Failed to upload image.';
        } else {
            $ext = strtolower(pathinfo($_FILES['image']['name'], PATHINFO_EXTENSION));
            if (!in_array($ext, ['jpg', 'jpeg', 'png', 'gif', 'webp', 'svg'], true)) {
                $errors[] = 'Invalid image type.';
            } else {
                $filename = 'product_' . time() . '_' . bin2hex(random_bytes(4)) . '.' . $ext;
                $destRel = 'uploads/products/' . $filename;
                $destAbs = __DIR__ . '/../../' . $destRel;
                if (move_uploaded_file($_FILES['image']['tmp_name'], $destAbs)) {
                    $imagePath = $destRel;
                    $uploadedImagePath = $destRel;
                } else {
                    $errors[] = 'Failed to upload image.';
                }
            }
        }
    }

    if (!$errors) {
        if ($isEdit) {
            $pdo->beginTransaction();
            $lock = $pdo->prepare(
                'SELECT category_id, name, meat_type, description, price, unit, pieces_per_pack, tray_quantity, tray_unit, min_stock_level, image_path, barcode, supplier, status
                 FROM products WHERE id = ? FOR UPDATE'
            );
            $lock->execute([$id]);
            $latestProduct = $lock->fetch();
            if (!$latestProduct) {
                $pdo->rollBack();
                if ($uploadedImagePath !== null) {
                    $uploadedImageAbs = __DIR__ . '/../../' . $uploadedImagePath;
                    if (is_file($uploadedImageAbs) && !unlink($uploadedImageAbs)) {
                        error_log('Unable to remove uploaded product image after product deletion: ' . $uploadedImageAbs);
                    }
                }
                unset($_SESSION['product_edit_snapshots'][$editSnapshotToken]);
                flash('error', 'Product not found.');
                redirect('modules/inventory/index.php');
            }

            $latestFields = [];
            foreach ($editableFields as $field) {
                $latestFields[$field] = $latestProduct[$field] ?? null;
            }
            if ($latestFields !== $snapshot['fields']) {
                $pdo->rollBack();
                if ($uploadedImagePath !== null) {
                    $uploadedImageAbs = __DIR__ . '/../../' . $uploadedImagePath;
                    if (is_file($uploadedImageAbs) && !unlink($uploadedImageAbs)) {
                        error_log('Unable to remove uploaded product image after edit conflict: ' . $uploadedImageAbs);
                    }
                }
                unset($_SESSION['product_edit_snapshots'][$editSnapshotToken]);
                flash('error', 'This product changed since you opened the form. Reload and review the latest values before saving your changes.');
                redirect('modules/inventory/form.php?id=' . $id);
            }

            $sql = 'UPDATE products SET category_id=?, name=?, meat_type=?, description=?, price=?, unit=?, pieces_per_pack=?, tray_quantity=?, tray_unit=?, min_stock_level=?, image_path=?, barcode=?, supplier=?, status=?, updated_by=?, updated_at=NOW() WHERE id=?';
            $pdo->prepare($sql)->execute([
                $data['category_id'], $data['name'], $data['meat_type'] ?: null, $data['description'] ?: null,
                $data['price'], $data['unit'], $data['pieces_per_pack'], $data['tray_quantity'], $data['tray_unit'], $data['min_stock_level'],
                $imagePath, $data['barcode'], $data['supplier'], $data['status'], current_user()['id'], $id,
            ]);
            $pdo->commit();
            unset($_SESSION['product_edit_snapshots'][$editSnapshotToken]);
            log_activity('product_update', 'inventory', 'Updated product', 'product', $id, null, $data);
            flash('success', 'Product updated.');
        } else {
            $sql = 'INSERT INTO products (category_id, name, meat_type, description, price, unit, pieces_per_pack, tray_quantity, tray_unit, stock_quantity, min_stock_level, image_path, barcode, supplier, status, created_by, updated_by)
                    VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)';
            $pdo->prepare($sql)->execute([
                $data['category_id'], $data['name'], $data['meat_type'] ?: null, $data['description'] ?: null,
                $data['price'], $data['unit'], $data['pieces_per_pack'], $data['tray_quantity'], $data['tray_unit'], $data['stock_quantity'], $data['min_stock_level'],
                $imagePath, $data['barcode'], $data['supplier'], $data['status'], current_user()['id'], current_user()['id'],
            ]);
            $newId = (int) $pdo->lastInsertId();
            if ($data['stock_quantity'] > 0) {
                $pdo->prepare(
                    'INSERT INTO stock_movements (product_id, movement_type, quantity_change, quantity_before, quantity_after, reference_type, remarks, performed_by)
                     VALUES (?, ?, ?, 0, ?, ?, ?, ?)'
                )->execute([$newId, 'initial', $data['stock_quantity'], $data['stock_quantity'], 'setup', 'Initial stock', current_user()['id']]);
            }
            log_activity('product_create', 'inventory', 'Created product', 'product', $newId, null, $data);
            flash('success', 'Product created.');
        }
        redirect('modules/inventory/index.php');
    }

    foreach ($errors as $err) flash('error', $err);
    $product = array_merge($product, $data);
    $product['image_path'] = $imagePath;
}

    $defaultTrayUnit = $product['tray_unit'] ?: ($product['unit'] === 'kg' ? 'kg' : ($product['unit'] === 'tray' ? 'piece' : $product['unit']));
require __DIR__ . '/../../includes/header.php';
?>
<div class="page-header">
    <div>
        <h1><?= e($isEdit ? 'Edit Product' : __('Add Product')) ?></h1>
        <p class="subtitle">Meat product details</p>
    </div>
    <a class="btn btn-outline-secondary" href="<?= e(base_url('modules/inventory/index.php')) ?>"><?= e(__('Cancel')) ?></a>
</div>

<div class="card">
    <div class="card-body">
        <form method="post" enctype="multipart/form-data">
            <?= csrf_field() ?>
            <?php if ($isEdit): ?>
                <input type="hidden" name="edit_snapshot_token" value="<?= e($editSnapshotToken) ?>">
            <?php endif; ?>
            <div class="row g-3">
                <div class="col-md-8">
                    <label class="form-label">Product name</label>
                    <input type="text" name="name" class="form-control" required value="<?= e($product['name']) ?>">
                </div>
                <div class="col-md-4">
                    <label class="form-label">Category</label>
                    <select name="category_id" class="form-select" required>
                        <option value="">Select category</option>
                        <?php foreach ($categories as $c): ?>
                            <option value="<?= (int) $c['id'] ?>" <?= (int) $product['category_id'] === (int) $c['id'] ? 'selected' : '' ?>><?= e($c['name']) ?></option>
                        <?php endforeach; ?>
                    </select>
                    <div class="form-text">Choose the group used to filter inventory and reports.</div>
                </div>
                <div class="col-12">
                    <label class="form-label">Description</label>
                    <textarea name="description" class="form-control" rows="2"><?= e((string) $product['description']) ?></textarea>
                </div>
                <div class="col-md-3">
                    <label class="form-label">Price</label>
                    <input type="number" step="0.01" min="0" name="price" class="form-control" required value="<?= e((string) $product['price']) ?>">
                </div>
                <div class="col-md-3">
                    <label class="form-label">Unit</label>
                    <select <?= $isEdit ? 'disabled' : 'name="unit"' ?> id="productUnit" class="form-select">
                        <?php foreach (PRODUCT_UNITS as $unit): ?>
                            <option value="<?= $unit ?>" <?= $product['unit'] === $unit ? 'selected' : '' ?>><?= $unit ?></option>
                        <?php endforeach; ?>
                    </select>
                    <?php if ($isEdit): ?>
                        <input type="hidden" name="unit" value="<?= e($product['unit']) ?>">
                        <div class="form-text">The stock unit is set when the product is created and cannot be changed later.</div>
                    <?php endif; ?>
                </div>
                <div class="col-md-3" id="piecesPerPackWrap">
                    <label class="form-label" for="piecesPerPack">Pieces per pack (optional)</label>
                    <input type="number" step="1" min="1" id="piecesPerPack" name="pieces_per_pack" class="form-control" value="<?= e((string) ($product['pieces_per_pack'] ?? '')) ?>">
                </div>
                <div class="col-md-3">
                    <label class="form-label" for="trayQuantity">Tray contains (optional)</label>
                    <input type="number" step="0.001" min="0.001" id="trayQuantity" name="tray_quantity" class="form-control" value="<?= e((string) ($product['tray_quantity'] ?? '')) ?>">
                </div>
                <div class="col-md-3">
                    <label class="form-label" for="trayUnit">Tray content unit</label>
                    <select name="tray_unit" id="trayUnit" class="form-select" data-selected="<?= e($defaultTrayUnit) ?>">
                        <?php foreach (['kg', 'piece', 'pack'] as $trayUnit): ?>
                            <option value="<?= e($trayUnit) ?>" <?= $defaultTrayUnit === $trayUnit ? 'selected' : '' ?>><?= e($trayUnit) ?></option>
                        <?php endforeach; ?>
                    </select>
                </div>
                <div class="col-12">
                    <div class="form-text">Stock stays in the selected product unit. These settings let sales and stock adjustments convert packs or trays accurately.</div>
                </div>
                <?php if (!$isEdit): ?>
                <div class="col-md-3">
                    <label class="form-label">Initial stock</label>
                    <input type="number" step="0.001" min="0" name="stock_quantity" class="form-control" value="<?= e((string) $product['stock_quantity']) ?>">
                </div>
                <?php endif; ?>
                <div class="col-md-3">
                    <label class="form-label">Min stock level</label>
                    <input type="number" step="0.001" min="0" name="min_stock_level" class="form-control" value="<?= e((string) $product['min_stock_level']) ?>">
                </div>
                <div class="col-md-3">
                    <label class="form-label">Barcode (optional)</label>
                    <input type="text" name="barcode" class="form-control" value="<?= e((string) $product['barcode']) ?>">
                </div>
                <div class="col-md-3">
                    <label class="form-label">Supplier (optional)</label>
                    <input type="text" name="supplier" class="form-control" value="<?= e((string) $product['supplier']) ?>">
                </div>
                <div class="col-md-3">
                    <label class="form-label"><?= e(__('Status')) ?></label>
                    <select name="status" class="form-select">
                        <?php foreach (['Active','Inactive','Archived'] as $s): ?>
                            <option value="<?= $s ?>" <?= $product['status'] === $s ? 'selected' : '' ?>><?= $s ?></option>
                        <?php endforeach; ?>
                    </select>
                </div>
                <div class="col-md-6">
                    <label class="form-label">Product image</label>
                    <input type="file" name="image" class="form-control" accept="image/*" <?= !$isEdit ? 'required' : '' ?>>
                    <div class="form-text"><?= $isEdit ? 'Upload a replacement image if needed.' : 'An image is required for every product.' ?></div>
                </div>
            </div>
            <div class="mt-3">
                <button type="submit" class="btn btn-primary"><?= e(__('Save')) ?></button>
            </div>
        </form>
    </div>
</div>
<script>
(() => {
    const baseUnit = document.getElementById('productUnit');
    const piecesWrap = document.getElementById('piecesPerPackWrap');
    const piecesInput = document.getElementById('piecesPerPack');
    const trayUnit = document.getElementById('trayUnit');
    const trayQuantity = document.getElementById('trayQuantity');
    if (!baseUnit || !piecesWrap || !piecesInput || !trayUnit || !trayQuantity) return;

    function updateConversionFields() {
        const unit = baseUnit.value;
        const allowed = unit === 'kg' ? ['kg'] : (unit === 'tray' ? ['kg', 'piece', 'pack'] : ['piece', 'pack']);
        const current = trayUnit.value || trayUnit.dataset.selected;
        trayUnit.replaceChildren();
        allowed.forEach((value) => {
            const option = document.createElement('option');
            option.value = value;
            option.textContent = value;
            trayUnit.appendChild(option);
        });
        trayUnit.value = allowed.includes(current) ? current : (unit === 'kg' ? 'kg' : (unit === 'tray' ? 'piece' : unit));
        trayUnit.dataset.selected = trayUnit.value;
        trayQuantity.step = trayUnit.value === 'kg' ? '0.001' : '1';

        const canUsePacks = unit !== 'kg' && !(unit === 'tray' && trayUnit.value === 'kg' && trayQuantity.value !== '');
        piecesWrap.hidden = !canUsePacks;
        piecesInput.disabled = !canUsePacks;
        if (!canUsePacks) piecesInput.value = '';
    }

    baseUnit.addEventListener('change', updateConversionFields);
    trayUnit.addEventListener('change', updateConversionFields);
    trayQuantity.addEventListener('input', updateConversionFields);
    updateConversionFields();
})();
</script>
<?php require __DIR__ . '/../../includes/footer.php'; ?>
