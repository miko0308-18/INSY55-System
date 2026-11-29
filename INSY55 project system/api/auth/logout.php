<?php
declare(strict_types=1);

require_once __DIR__ . '/_bootstrap.php';
api_require_method('POST');

$data = api_request_data();
if ($data === null) {
    api_error('invalid_json', 'Request body must be valid JSON or a form submission.', 400);
}
api_require_csrf($data);

if (is_logged_in()) {
    log_activity('logout', 'auth', 'User logged out', 'user', current_user()['id']);
}
destroy_authenticated_session();

api_response(['success' => true, 'data' => ['message' => 'Logged out successfully.']]);
