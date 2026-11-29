<?php
declare(strict_types=1);

require_once __DIR__ . '/auth_service.php';

if (is_logged_in()) {
    log_activity('logout', 'auth', 'User logged out', 'user', current_user()['id']);
}

destroy_authenticated_session();
session_start();
flash('success', __('Logged out successfully.'));
redirect('login.php');
