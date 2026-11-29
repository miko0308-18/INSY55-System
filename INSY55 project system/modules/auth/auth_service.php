<?php
declare(strict_types=1);

require_once __DIR__ . '/../../includes/bootstrap.php';

/** @return array{status:string,user?:array} */
function authenticate_credentials(string $login, string $password): array
{
    $stmt = db()->prepare(
        'SELECT u.*, r.name AS role_name, r.slug AS role_slug
         FROM users u
         INNER JOIN roles r ON r.id = u.role_id
         WHERE u.username = ? OR u.email = ?
         LIMIT 1'
    );
    $stmt->execute([$login, $login]);
    $user = $stmt->fetch();

    if (!$user || !password_verify($password, $user['password_hash'])) {
        return ['status' => 'invalid'];
    }
    if ($user['status'] !== STATUS_ACTIVE) {
        return ['status' => 'inactive'];
    }

    return ['status' => 'authenticated', 'user' => $user];
}

function set_authenticated_session(array $user): void
{
    session_regenerate_id(true);
    $_SESSION['user'] = [
        'id' => (int) $user['id'],
        'username' => $user['username'],
        'email' => $user['email'],
        'full_name' => $user['full_name'],
        'role_id' => (int) $user['role_id'],
        'role_name' => $user['role_name'],
        'role_slug' => $user['role_slug'],
        'avatar_path' => $user['avatar_path'],
        'language_preference' => $user['language_preference'],
        'is_owner' => (int) $user['is_owner'],
    ];
    $_SESSION['lang'] = $user['language_preference'] ?: 'en';
    $_SESSION['csrf_token'] = bin2hex(random_bytes(32));

    db()->prepare('UPDATE users SET last_login_at = NOW() WHERE id = ?')->execute([(int) $user['id']]);
    log_activity('login', 'auth', 'User logged in', 'user', $user['id']);
}

/** Refresh role and active status from the database for protected API requests. */
function refresh_authenticated_session_user(): ?array
{
    $userId = (int) ($_SESSION['user']['id'] ?? 0);
    if ($userId <= 0) {
        return null;
    }

    $stmt = db()->prepare(
        'SELECT u.id, u.username, u.email, u.full_name, u.role_id, u.avatar_path,
                u.language_preference, u.is_owner, u.status, r.name AS role_name, r.slug AS role_slug
         FROM users u
         INNER JOIN roles r ON r.id = u.role_id
         WHERE u.id = ?
         LIMIT 1'
    );
    $stmt->execute([$userId]);
    $user = $stmt->fetch();
    if (!$user || $user['status'] !== STATUS_ACTIVE) {
        return null;
    }

    unset($user['status']);
    $user['id'] = (int) $user['id'];
    $user['role_id'] = (int) $user['role_id'];
    $user['is_owner'] = (int) $user['is_owner'];
    $_SESSION['user'] = $user;
    $_SESSION['lang'] = $user['language_preference'] ?: 'en';
    return $user;
}

function destroy_authenticated_session(): void
{
    $_SESSION = [];
    if (ini_get('session.use_cookies')) {
        $params = session_get_cookie_params();
        setcookie(session_name(), '', time() - 42000, $params['path'], $params['domain'] ?? '', $params['secure'], $params['httponly']);
    }
    session_destroy();
}
