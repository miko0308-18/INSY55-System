<?php
declare(strict_types=1);

require_once __DIR__ . '/../config/constants.php';

function product_unit_conversion_factors(array $product): array
{
    $baseUnit = (string) ($product['unit'] ?? '');
    if (!in_array($baseUnit, PRODUCT_UNITS, true)) {
        return [];
    }

    $factors = [$baseUnit => 1.0];
    $piecesPerPack = (int) ($product['pieces_per_pack'] ?? 0);
    $trayQuantity = (float) ($product['tray_quantity'] ?? 0);
    $trayUnit = (string) ($product['tray_unit'] ?? '');

    if ($baseUnit === 'kg') {
        if ($trayQuantity > 0 && $trayUnit === 'kg') {
            $factors['tray'] = $trayQuantity;
        }
        return $factors;
    }

    if ($baseUnit === 'tray' && $trayQuantity > 0 && $trayUnit === 'kg') {
        $factors['kg'] = 1 / $trayQuantity;
        return $factors;
    }

    $piecesPerStockUnit = null;
    if ($baseUnit === 'piece') {
        $piecesPerStockUnit = 1.0;
    } elseif ($baseUnit === 'pack' && $piecesPerPack > 0) {
        $piecesPerStockUnit = (float) $piecesPerPack;
    } elseif ($baseUnit === 'tray' && $trayQuantity > 0 && $trayUnit === 'piece') {
        $piecesPerStockUnit = $trayQuantity;
    } elseif ($baseUnit === 'tray' && $trayQuantity > 0 && $trayUnit === 'pack' && $piecesPerPack > 0) {
        $piecesPerStockUnit = $trayQuantity * $piecesPerPack;
    }

    if ($piecesPerStockUnit === null) {
        if ($baseUnit === 'pack' && $trayQuantity > 0 && $trayUnit === 'pack') {
            $factors['tray'] = $trayQuantity;
        } elseif ($baseUnit === 'tray' && $trayQuantity > 0 && $trayUnit === 'pack') {
            $factors['pack'] = 1 / $trayQuantity;
        }
        return $factors;
    }

    $factors['piece'] = 1 / $piecesPerStockUnit;
    if ($piecesPerPack > 0) {
        $factors['pack'] = $piecesPerPack / $piecesPerStockUnit;
    }

    if ($trayQuantity > 0 && in_array($trayUnit, ['piece', 'pack'], true)) {
        if ($trayUnit === 'piece') {
            $factors['tray'] = $trayQuantity / $piecesPerStockUnit;
        } elseif ($trayUnit === 'pack' && $piecesPerPack > 0) {
            $factors['tray'] = ($trayQuantity * $piecesPerPack) / $piecesPerStockUnit;
        }
    }

    return $factors;
}

function convert_product_quantity_to_stock_unit(array $product, string $unit, float $quantity): float
{
    if (!is_finite($quantity) || $quantity <= 0) {
        throw new DomainException('Quantity must be greater than zero.');
    }

    $factors = product_unit_conversion_factors($product);
    if (!isset($factors[$unit])) {
        throw new DomainException('That unit is not configured for this product.');
    }

    $stockQuantity = round($quantity * $factors[$unit], 3);
    if ($stockQuantity <= 0) {
        throw new DomainException('The converted quantity is below the product stock precision.');
    }

    return $stockQuantity;
}
