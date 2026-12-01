<?php
declare(strict_types=1);

require_once __DIR__ . '/../../includes/auth_check.php';
require_admin();
require_once __DIR__ . '/sales_helper.php';

$editId = (int) get('id', 0);
$editing = null;
if ($editId === 0 && !can_record_sales()) {
    flash('error', 'Only Admin can record sales.');
    redirect('modules/sales/history.php');
}
if ($editId > 0) {
    $editing = get_sale_with_items($editId);
    if (!$editing || !can_edit_sale($editing)) {
        flash('error', 'You cannot edit this sale.');
        redirect('modules/sales/history.php');
    }
}

$pageTitle = page_title($editing ? 'Edit Sale' : __('Record Sale'));
$editStockCredits = [];
if ($editing) {
    foreach ($editing['items'] as $item) {
        $productId = (int) $item['product_id'];
        $editStockCredits[$productId] = ($editStockCredits[$productId] ?? 0)
            + (float) ($item['stock_quantity_snapshot'] ?? $item['quantity']);
    }
}
$products = fetch_active_products_for_sale(array_keys($editStockCredits));
$extraScripts = ['assets/js/sales.js?v=' . filemtime(__DIR__ . '/../../assets/js/sales.js')];

if (request_method() === 'POST') {
    require_csrf();
    $step = (string) post('step', 'review');

    try {
        $items = parse_sale_items_from_post();
        $payload = [
            'customer_name' => trim((string) post('customer_name')) ?: null,
            'discount_percent' => 0.0,
            'vat_rate_percent' => 0.0,
            'payment_method' => $editing['payment_method'] ?? PAYMENT_CASH,
            'amount_paid' => (float) post('amount_paid', 0),
            'remarks' => trim((string) post('remarks')) ?: null,
            'items' => $items,
        ];

        if ($step === 'review') {
            $_SESSION['sale_draft'] = $payload;
            $_SESSION['sale_draft_edit_id'] = $editId ?: null;
            redirect('modules/sales/review.php');
        }

        if ($step === 'save') {
            if (empty($_SESSION['sale_draft'])) {
                throw new RuntimeException('Sale draft expired. Please re-enter the sale.');
            }
            $draft = $_SESSION['sale_draft'];
            $existingId = $_SESSION['sale_draft_edit_id'] ?? null;
            $saleId = save_sale_transaction($draft, $existingId ? (int) $existingId : null);
            unset($_SESSION['sale_draft'], $_SESSION['sale_draft_edit_id']);
            flash('success', 'Sale saved successfully.');
            redirect('modules/sales/receipt.php?id=' . $saleId);
        }
    } catch (Throwable $e) {
        flash('error', $e->getMessage());
    }
}

require __DIR__ . '/../../includes/header.php';
?>
<div class="page-header">
    <div>
        <h1><?= e($editing ? 'Edit Sale' : __('Record Sale')) ?></h1>
        <p class="subtitle">Select products, enter quantities, then review before saving</p>
    </div>
    <a class="btn btn-outline-secondary btn-invert-hover" href="<?= e(base_url('modules/sales/history.php')) ?>"><?= e(__('Sales History')) ?></a>
</div>

<form method="post" id="saleForm">
    <?= csrf_field() ?>
    <input type="hidden" name="step" value="review">

    <div class="row g-3">
        <div class="col-lg-8">
            <div class="card mb-3">
                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-center mb-2">
                        <h2 class="h6 mb-0">Line items</h2>
                        <button type="button" class="btn btn-sm btn-outline-primary btn-invert-hover" id="addLineBtn"><i class="bi bi-plus"></i> Add item</button>
                    </div>
                    <div id="saleLines">
                        <?php if ($editing): foreach ($editing['items'] as $item): ?>
                            <div class="row g-2 align-items-end sale-line mb-2"
                                data-initial-unit="<?= e($item['unit_snapshot']) ?>"
                                data-initial-stock-quantity="<?= e((string) ($item['stock_quantity_snapshot'] ?? '')) ?>">
                                <div class="col-md-5">
                                    <label class="form-label">Product</label>
                                    <div class="position-relative product-autocomplete">
                                        <input type="search" class="form-control product-search" placeholder="Search products..." aria-label="Search products" autocomplete="off" required>
                                        <div class="list-group product-suggestions" role="listbox" hidden></div>
                                    </div>
                                    <select name="product_id[]" class="product-select" aria-hidden="true" tabindex="-1" hidden>
                                        <option value="">Select product</option>
                                        <?php foreach ($products as $p): ?>
                                            <option value="<?= (int) $p['id'] ?>"
                                                data-price="<?= e($p['price']) ?>"
                                                data-stock="<?= e((string) ((float) $p['stock_quantity'] + (float) ($editStockCredits[(int) $p['id']] ?? 0))) ?>"
                                                data-base-unit="<?= e($p['unit']) ?>"
                                                data-unit-factors="<?= e(json_encode(product_unit_conversion_factors($p), JSON_THROW_ON_ERROR)) ?>"
                                                <?= (int) $item['product_id'] === (int) $p['id'] ? 'selected' : '' ?>>
                                                <?= e($p['name'] . ' (' . $p['stock_quantity'] . ' ' . $p['unit'] . ')') ?>
                                            </option>
                                        <?php endforeach; ?>
                                    </select>
                                </div>
                                <div class="col-md-2">
                                    <label class="form-label">Qty</label>
                                    <input type="number" step="0.001" min="0.001" name="quantity[]" class="form-control qty-input" value="<?= e($item['quantity']) ?>" required>
                                </div>
                                <div class="col-md-3">
                                    <label class="form-label">Unit</label>
                                    <select name="unit[]" class="form-select unit-select" required>
                                        <option value="">Select unit</option>
                                    </select>
                                </div>
                                <div class="col-md-2">
                                    <button type="button" class="btn btn-outline-danger btn-invert-hover w-100 remove-line"><?= e(__('Remove')) ?></button>
                                </div>
                            </div>
                        <?php endforeach; else: ?>
                            <div class="row g-2 align-items-end sale-line mb-2">
                                <div class="col-md-5">
                                    <label class="form-label">Product</label>
                                    <div class="position-relative product-autocomplete">
                                        <input type="search" class="form-control product-search" placeholder="Search products..." aria-label="Search products" autocomplete="off" required>
                                        <div class="list-group product-suggestions" role="listbox" hidden></div>
                                    </div>
                                    <select name="product_id[]" class="product-select" aria-hidden="true" tabindex="-1" hidden>
                                        <option value="">Select product</option>
                                        <?php foreach ($products as $p): ?>
                                            <option value="<?= (int) $p['id'] ?>" data-price="<?= e($p['price']) ?>" data-stock="<?= e($p['stock_quantity']) ?>" data-base-unit="<?= e($p['unit']) ?>" data-unit-factors="<?= e(json_encode(product_unit_conversion_factors($p), JSON_THROW_ON_ERROR)) ?>">
                                                <?= e($p['name'] . ' (' . $p['stock_quantity'] . ' ' . $p['unit'] . ')') ?>
                                            </option>
                                        <?php endforeach; ?>
                                    </select>
                                </div>
                                <div class="col-md-2">
                                    <label class="form-label">Qty</label>
                                    <input type="number" step="0.001" min="0.001" name="quantity[]" class="form-control qty-input" value="1" required>
                                </div>
                                <div class="col-md-3">
                                    <label class="form-label">Unit</label>
                                    <select name="unit[]" class="form-select unit-select" required disabled>
                                        <option value="">Select unit</option>
                                    </select>
                                </div>
                                <div class="col-md-2">
                                    <button type="button" class="btn btn-outline-danger btn-invert-hover w-100 remove-line"><?= e(__('Remove')) ?></button>
                                </div>
                            </div>
                        <?php endif; ?>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-lg-4">
            <div class="card">
                <div class="card-body">
                    <div class="mb-3">
                        <label class="form-label">Customer name (optional)</label>
                        <input type="text" name="customer_name" class="form-control" value="<?= e((string) ($editing['customer_name'] ?? '')) ?>">
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Amount paid</label>
                        <input type="number" step="0.01" min="0" name="amount_paid" id="amountPaid" class="form-control" value="<?= e((string) ($editing['amount_paid'] ?? '')) ?>" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Remarks</label>
                        <input type="text" name="remarks" class="form-control" value="<?= e((string) ($editing['remarks'] ?? '')) ?>">
                    </div>
                    <hr>
                    <div class="d-flex justify-content-between"><span>Subtotal</span><strong id="subtotalDisplay">₱0.00</strong></div>
                    <div class="d-flex justify-content-between mb-2"><span>Total</span><strong id="totalDisplay">₱0.00</strong></div>
                    <div class="d-flex justify-content-between mb-3"><span>Change</span><strong id="changeDisplay">₱0.00</strong></div>
                    <button type="submit" class="btn btn-primary w-100"><?= e(__('Review Sale')) ?></button>
                </div>
            </div>
        </div>
    </div>
</form>

<template id="saleLineTemplate">
    <div class="row g-2 align-items-end sale-line mb-2">
        <div class="col-md-5">
            <label class="form-label">Product</label>
            <div class="position-relative product-autocomplete">
                <input type="search" class="form-control product-search" placeholder="Search products..." aria-label="Search products" autocomplete="off" required>
                <div class="list-group product-suggestions" role="listbox" hidden></div>
            </div>
            <select name="product_id[]" class="product-select" aria-hidden="true" tabindex="-1" hidden>
                <option value="">Select product</option>
                <?php foreach ($products as $p): ?>
                    <option value="<?= (int) $p['id'] ?>" data-price="<?= e($p['price']) ?>" data-stock="<?= e($p['stock_quantity']) ?>" data-base-unit="<?= e($p['unit']) ?>" data-unit-factors="<?= e(json_encode(product_unit_conversion_factors($p), JSON_THROW_ON_ERROR)) ?>">
                        <?= e($p['name'] . ' (' . $p['stock_quantity'] . ' ' . $p['unit'] . ')') ?>
                    </option>
                <?php endforeach; ?>
            </select>
        </div>
        <div class="col-md-2">
            <label class="form-label">Qty</label>
            <input type="number" step="0.001" min="0.001" name="quantity[]" class="form-control qty-input" value="1" required>
        </div>
        <div class="col-md-3">
            <label class="form-label">Unit</label>
            <select name="unit[]" class="form-select unit-select" required disabled>
                <option value="">Select unit</option>
            </select>
        </div>
        <div class="col-md-2">
            <button type="button" class="btn btn-outline-danger btn-invert-hover w-100 remove-line"><?= e(__('Remove')) ?></button>
        </div>
    </div>
</template>
<?php require __DIR__ . '/../../includes/footer.php'; ?>
