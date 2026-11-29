# Same-origin authentication API

These endpoints use the application's existing PHP session cookie, user table, role table, and CSRF helper. They are intended for the web application on the same origin; they do not issue bearer tokens or enable cross-origin access.

## Endpoints

| Method | Path | Purpose |
| --- | --- | --- |
| `GET` | `/api/auth/csrf.php` | Start/reuse the PHP session and return a CSRF token |
| `POST` | `/api/auth/login.php` | Verify username/email and password, then create the session |
| `GET` | `/api/auth/session.php` | Validate the current session and return the current user and role |
| `POST` | `/api/auth/logout.php` | Validate CSRF, log out, and destroy the session |

Login and logout requests accept JSON or standard form submissions. For JSON requests, send the CSRF token in the `X-CSRF-Token` header. Always include browser credentials so the session cookie is sent and retained.

```js
const csrfResponse = await fetch('api/auth/csrf.php', {
  credentials: 'same-origin'
});
const { data: { csrf_token: csrfToken } } = await csrfResponse.json();

const loginResponse = await fetch('api/auth/login.php', {
  method: 'POST',
  credentials: 'same-origin',
  headers: {
    'Content-Type': 'application/json',
    'X-CSRF-Token': csrfToken
  },
  body: JSON.stringify({ login: 'username-or-email', password: 'password' })
});
```

Successful responses use `{ "success": true, "data": ... }`; errors use `{ "success": false, "error": { "code": ..., "message": ... } }`. The session check reloads account status and role from MySQL, so inactive or missing accounts lose API access. Auth responses are sent with no-store cache headers.
