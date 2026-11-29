<?php
declare(strict_types=1);

require_once __DIR__ . '/../../modules/auth/auth_service.php';

function api_response(array $payload, int $status = 200): void
{
    header('Cache-Control: no-store, private');
    header('Pragma: no-cache');
    json_response($payload, $status);
}

function api_error(string $code, string $message, int $status): void
{
    api_response(['success' => false, 'error' => ['code' => $code, 'message' => $message]], $status);
}

function api_require_method(string $method): void
{
    if (request_method() !== strtoupper($method)) {
        header('Allow: ' . strtoupper($method));
        api_error('method_not_allowed', 'Method not allowed.', 405);
    }
}

/** Read a JSON request body, or use standard form fields for same-origin forms. */
function api_request_data(): ?array
{
    $contentType = strtolower(trim(explode(';', $_SERVER['CONTENT_TYPE'] ?? '')[0]));
    if ($contentType === 'application/json') {
        $decoded = json_decode((string) file_get_contents('php://input'), true);
        return is_array($decoded) ? $decoded : null;
    }
    return $_POST;
}

function api_require_csrf(array $data): void
{
    $token = $_SERVER['HTTP_X_CSRF_TOKEN'] ?? ($data['csrf_token'] ?? null);
    if (!is_string($token) || !verify_csrf($token)) {
        api_error('csrf_failed', 'Invalid or missing CSRF token.', 419);
    }
}

function api_require_authenticated_user(): array
{
    if (!is_logged_in()) {
        api_error('unauthenticated', 'Please log in to continue.', 401);
    }

    $user = refresh_authenticated_session_user();
    if ($user === null) {
        destroy_authenticated_session();
        api_error('unauthenticated', 'Your session is no longer valid. Please log in again.', 401);
    }

    return $user;
}

function api_user_payload(array $user): array
{
    return [
        'id' => (int) $user['id'],
        'username' => (string) $user['username'],
        'email' => (string) $user['email'],
        'full_name' => (string) $user['full_name'],
        'role' => [
            'id' => (int) $user['role_id'],
            'name' => (string) $user['role_name'],
            'slug' => (string) $user['role_slug'],
        ],
        'avatar_path' => $user['avatar_path'],
        'language_preference' => (string) $user['language_preference'],
        'is_owner' => (bool) $user['is_owner'],
    ];
}
