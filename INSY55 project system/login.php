<?php
declare(strict_types=1);

require_once __DIR__ . '/includes/bootstrap.php';

if (is_logged_in()) {
    redirect('modules/dashboard/index.php');
}

$error = '';

if (request_method() === 'POST') {
    require_csrf();
    $login = trim((string) post('login', ''));
    $password = (string) post('password', '');

    if ($login === '' || $password === '') {
        $error = __('Invalid username or password.');
    } else {
        $stmt = db()->prepare(
            'SELECT u.*, r.name AS role_name, r.slug AS role_slug
             FROM users u
             INNER JOIN roles r ON r.id = u.role_id
             WHERE (u.username = ? OR u.email = ?)
             LIMIT 1'
        );
        $stmt->execute([$login, $login]);
        $user = $stmt->fetch();

        if (!$user || !password_verify($password, $user['password_hash'])) {
            $error = __('Invalid username or password.');
        } elseif ($user['status'] !== STATUS_ACTIVE) {
            $error = __('Account is not active.');
        } else {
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

            $upd = db()->prepare('UPDATE users SET last_login_at = NOW() WHERE id = ?');
            $upd->execute([(int) $user['id']]);

            log_activity('login', 'auth', 'User logged in', 'user', $user['id']);
            flash('success', __('Welcome back') . ', ' . $user['full_name'] . '!');
            redirect('modules/dashboard/index.php');
        }
    }
}
?>
<!DOCTYPE html>
<html lang="<?= e(current_lang()) ?>">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?= e(__('Login')) ?> | <?= e(app_config('name')) ?></title>
    <link href="<?= e(base_url('assets/css/login.css')) ?>" rel="stylesheet">
</head>
<body class="login-page">
<main class="container">
    <section class="form" aria-labelledby="login-heading">
        <div class="form-logo">
            <img src="<?= e(base_url('assets/images/login/comenmeatslogo.png')) ?>" alt="<?= e(app_config('business.name')) ?> logo">
        </div>
        <header class="form-header">
            <h1 id="login-heading"><?= e(__('Welcome back')) ?></h1>
            <p><?= e(__('Sign in')) ?> to continue.</p>
        </header>

        <?php if ($error): ?>
            <div class="alert alert-danger" role="alert"><?= e($error) ?></div>
        <?php endif; ?>
        <?php render_flashes(); ?>

        <form action="<?= e(base_url('login.php')) ?>" method="post" class="form-box" autocomplete="on">
            <?= csrf_field() ?>
            <div class="input-group">
                <input type="text" id="login" name="login" class="input-field" placeholder=" " required autocomplete="username" value="<?= e((string) post('login', '')) ?>">
                <label for="login" class="floating-label"><?= e(__('Username or Email')) ?></label>
            </div>
            <div class="input-group">
                <input type="password" id="password" name="password" class="input-field" placeholder=" " required autocomplete="current-password">
                <label for="password" class="floating-label"><?= e(__('Password')) ?></label>
                <button class="eye-icon" type="button" id="togglePassword" aria-label="Show password" aria-pressed="false">
                    <img src="<?= e(base_url('assets/images/login/eye-close.png')) ?>" alt="" aria-hidden="true">
                </button>
            </div>
            <p class="login-help">Forgot your password? Contact your administrator.</p>
            <button type="submit" class="btn-login btn-login--submit"><?= e(__('Sign in')) ?></button>
        </form>

        <aside class="demo-accounts" aria-label="Demo accounts">
            <strong>Demo accounts</strong>
            <p><span>Admin:</span> <code>admin</code> / <code>Admin@123</code></p>
            <p><span>Staff:</span> <code>staff</code> / <code>Staff@123</code></p>
            <p><span>Staff:</span> <code>staff.maria</code> / <code>Staff@123</code></p>
        </aside>
    </section>
</main>
<script>
(function () {
    var toggle = document.getElementById('togglePassword');
    var password = document.getElementById('password');
    if (toggle && password) {
        var icon = toggle.querySelector('img');
        toggle.addEventListener('click', function () {
            var isHidden = password.type === 'password';
            password.type = isHidden ? 'text' : 'password';
            toggle.setAttribute('aria-label', isHidden ? 'Hide password' : 'Show password');
            toggle.setAttribute('aria-pressed', isHidden ? 'true' : 'false');
            if (icon) {
                icon.src = isHidden
                    ? <?= json_encode(base_url('assets/images/login/eye-open.png')) ?>
                    : <?= json_encode(base_url('assets/images/login/eye-close.png')) ?>;
            }
        });
    }

    document.querySelectorAll('.alert .btn-close').forEach(function (button) {
        button.addEventListener('click', function () {
            button.closest('.alert').remove();
        });
    });
})();
</script>
</body>
</html>
