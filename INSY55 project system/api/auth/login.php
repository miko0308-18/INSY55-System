<?php
declare(strict_types=1);

require_once __DIR__ . '/_bootstrap.php';
api_require_method('POST');

$data = api_request_data();
if ($data === null) {
    api_error('invalid_json', 'Request body must be a valid JSON object or form submission.', 400);
}
api_require_csrf($data);

$login = trim((string) ($data['login'] ?? $data['username'] ?? $data['email'] ?? ''));
$password = (string) ($data['password'] ?? '');
if ($login === '' || $password === '') {
    api_error('missing_credentials', 'Username or email and password are required.', 422);
}

$result = authenticate_credentials($login, $password);
if ($result['status'] === 'invalid') {
    api_error('invalid_credentials', 'Invalid username or password.', 401);
}
if ($result['status'] === 'inactive') {
    api_error('account_inactive', 'Account is not active.', 403);
}

set_authenticated_session($result['user']);
$user = refresh_authenticated_session_user();
if ($user === null) {
    destroy_authenticated_session();
    api_error('account_inactive', 'Account is not active.', 403);
}
api_response([
    'success' => true,
    'data' => [
        'user' => api_user_payload($user),
        'csrf_token' => csrf_token(),
    ],
]);
