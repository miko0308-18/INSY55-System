<?php
declare(strict_types=1);

require_once __DIR__ . '/_bootstrap.php';
api_require_method('GET');

api_response([
    'success' => true,
    'data' => ['csrf_token' => csrf_token()],
]);
