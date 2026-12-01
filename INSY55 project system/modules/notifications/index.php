<?php
declare(strict_types=1);

require_once __DIR__ . '/../../includes/auth_check.php';

$pageTitle = page_title(__('Notifications'));
$userId = (int) current_user()['id'];
$filter = (string) get('filter', 'all');
if (!in_array($filter, ['all', 'unread', 'read'], true)) {
    $filter = 'all';
}

$notifications = fetch_user_notifications($userId, $filter === 'all' ? null : $filter, 100);
$severityStatuses = [
    'danger' => ['level' => 'critical', 'label' => __('Warning'), 'icon' => 'bi-exclamation-triangle-fill'],
    'warning' => ['level' => 'warning', 'label' => __('Warning'), 'icon' => 'bi-exclamation-circle-fill'],
    'success' => ['level' => 'healthy', 'label' => __('Success'), 'icon' => 'bi-check-circle-fill'],
    'info' => ['level' => 'info', 'label' => __('Information'), 'icon' => 'bi-info-circle-fill'],
];

require __DIR__ . '/../../includes/header.php';
?>
<div class="notifications-page">
<div class="page-header">
    <div>
        <h1><?= e(__('Notifications')) ?></h1>
        <p class="subtitle">Role-specific in-app alerts and notification history</p>
</div>
    <div class="d-flex gap-2">
        <form method="post" action="<?= e(base_url('modules/notifications/actions.php')) ?>">
            <?= csrf_field() ?>
            <input type="hidden" name="action" value="mark_all_read">
            <button type="submit" class="btn btn-outline-primary btn-invert-hover btn-sm"><?= e(__('Mark as read')) ?> (All)</button>
        </form>
        <form method="post" action="<?= e(base_url('modules/notifications/actions.php')) ?>">
            <?= csrf_field() ?>
            <input type="hidden" name="action" value="clear_read">
            <button type="submit" class="btn btn-outline-secondary btn-invert-hover btn-sm" data-confirm="Clear all read notifications?"><?= e(__('Clear')) ?> Read</button>
        </form>
    </div>
</div>

<div class="card mb-3">
    <div class="card-body d-flex gap-2 flex-wrap">
        <a class="btn btn-sm btn-invert-hover notification-filter <?= $filter === 'all' ? 'btn-primary is-active' : 'btn-outline-primary' ?>" href="<?= e(base_url('modules/notifications/index.php?filter=all')) ?>" <?= $filter === 'all' ? 'aria-current="page"' : '' ?>>All</a>
        <a class="btn btn-sm btn-invert-hover notification-filter <?= $filter === 'unread' ? 'btn-primary is-active' : 'btn-outline-primary' ?>" href="<?= e(base_url('modules/notifications/index.php?filter=unread')) ?>" <?= $filter === 'unread' ? 'aria-current="page"' : '' ?>>Unread</a>
        <a class="btn btn-sm btn-invert-hover notification-filter <?= $filter === 'read' ? 'btn-primary is-active' : 'btn-outline-primary' ?>" href="<?= e(base_url('modules/notifications/index.php?filter=read')) ?>" <?= $filter === 'read' ? 'aria-current="page"' : '' ?>>Read</a>
    </div>
</div>

<div class="card">
    <div class="list-group notification-list">
        <?php if (!$notifications): ?>
            <div class="p-4 text-center text-muted"><?= e(__('No records found.')) ?></div>
        <?php endif; ?>
        <?php foreach ($notifications as $n): ?>
            <?php
            $severity = $n['severity'] ?? 'info';
            $severityStatus = $severityStatuses[$severity] ?? $severityStatuses['info'];
            if (($n['notification_type'] ?? '') === 'out_of_stock') {
                $severityStatus['label'] = __('Out of Stock');
            }
            $isRead = (int) ($n['is_read'] ?? 0) === 1;
            $message = (string) $n['message'];
            if (($n['notification_type'] ?? '') === 'sale_recorded') {
                $recordedByPosition = strpos($message, ' was recorded by ');
                if ($recordedByPosition !== false) {
                    $message = substr($message, 0, $recordedByPosition) . ' was recorded.';
                }
            }
            ?>
            <div class="list-group-item notification-item status-<?= e($severityStatus['level']) ?> <?= $isRead ? '' : 'notification-unread' ?>">
                <div class="d-flex justify-content-between align-items-start gap-3">
                    <div class="flex-grow-1">
                        <div class="d-flex align-items-center gap-2 mb-1">
                            <span class="status-chip status-<?= e($severityStatus['level']) ?>">
                                <i class="bi <?= e($severityStatus['icon']) ?>" aria-hidden="true"></i>
                                <?= e($severityStatus['label']) ?>
                            </span>
                            <strong><?= e($n['title']) ?></strong>
                            <?php if (!$isRead): ?><span class="status-chip status-info"><?= e(__('New')) ?></span><?php endif; ?>
                        </div>
                        <div class="text-muted small mb-1"><?= e($message) ?></div>
                        <div class="text-muted small"><?= e($n['notified_at'] ?? '') ?> · <?= e($n['notification_type'] ?? '') ?></div>
                        <?php if (!empty($n['action_url'])): ?>
                            <a class="small" href="<?= e(base_url('modules/notifications/open.php?id=' . (int) $n['notification_id'])) ?>">Open alert</a>
                        <?php endif; ?>
                    </div>
                    <div class="d-flex flex-column gap-1">
                        <?php if (!$isRead): ?>
                            <form method="post" action="<?= e(base_url('modules/notifications/actions.php')) ?>">
                                <?= csrf_field() ?>
                                <input type="hidden" name="action" value="mark_read">
                                <input type="hidden" name="id" value="<?= (int) $n['notification_id'] ?>">
                                <button type="submit" class="btn btn-sm btn-outline-primary btn-invert-hover"><?= e(__('Mark as read')) ?></button>
                            </form>
                        <?php endif; ?>
                        <form method="post" action="<?= e(base_url('modules/notifications/actions.php')) ?>">
                            <?= csrf_field() ?>
                            <input type="hidden" name="action" value="clear">
                            <input type="hidden" name="id" value="<?= (int) $n['notification_id'] ?>">
                            <button type="submit" class="btn btn-sm btn-outline-secondary btn-invert-hover"><?= e(__('Clear')) ?></button>
                        </form>
                    </div>
                </div>
            </div>
        <?php endforeach; ?>
    </div>
</div>

 </div>
<?php require __DIR__ . '/../../includes/footer.php'; ?>
