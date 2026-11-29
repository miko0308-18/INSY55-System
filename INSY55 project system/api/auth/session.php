<?php
declare(strict_types=1);

require_once __DIR__ . '/_bootstrap.php';
api_require_method('GET');

$user = api_require_authenticated_user();

api_response([
    'success' => true,
    'data' => [
        'user' => api_user_payload($user),
        'csrf_token' => csrf_token(),
    ],
]);
