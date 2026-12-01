<?php
declare(strict_types=1);

require_once __DIR__ . '/auth_service.php';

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
        $result = authenticate_credentials($login, $password);
        if ($result['status'] === 'invalid') {
            $error = __('Invalid username or password.');
        } elseif ($result['status'] === 'inactive') {
            $error = __('Account is not active.');
        } else {
            set_authenticated_session($result['user']);
            flash('success', __('Signed in successfully.'));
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
    <link rel="icon" type="image/png" href="<?= e(base_url('assets/images/login/comenmeatslogo.png')) ?>">
    <link rel="shortcut icon" type="image/png" href="<?= e(base_url('assets/images/login/comenmeatslogo.png')) ?>">
    <link href="<?= e(base_url('assets/css/login.css') . '?v=' . filemtime(__DIR__ . '/../../assets/css/login.css')) ?>" rel="stylesheet">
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
                    <img src="<?= e(base_url('assets/images/login/eye-close.svg')) ?>" alt="" aria-hidden="true">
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
                    ? <?= json_encode(base_url('assets/images/login/eye-open.svg')) ?>
                    : <?= json_encode(base_url('assets/images/login/eye-close.svg')) ?>;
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
