<?php
namespace App\Core;

/**
 * Session-based authentication with brute-force protection.
 */
final class Auth
{
    private static ?Auth $instance = null;
    private ?array $user = null;
    private bool $loaded = false;

    private function __construct() {}

    public static function instance(): Auth
    {
        return self::$instance ??= new self();
    }

    public function user(): ?array
    {
        if (!$this->loaded) {
            $this->loaded = true;
            $id = $_SESSION['user_id'] ?? null;
            if ($id) {
                $this->user = DB::one(
                    'SELECT u.*, r.slug AS role_slug, r.name AS role_name
                     FROM users u LEFT JOIN roles r ON r.id = u.role_id
                     WHERE u.id = ? AND u.status = "active" LIMIT 1',
                    [$id]
                );
                if (!$this->user) {
                    $this->logout();
                }
            }
        }
        return $this->user;
    }

    public function id(): ?int
    {
        return isset($this->user()['id']) ? (int) $this->user()['id'] : null;
    }

    public function role(): ?string
    {
        return $this->user()['role_slug'] ?? null;
    }

    public function check(): bool
    {
        return $this->user() !== null;
    }

    public function guest(): bool
    {
        return !$this->check();
    }

    public function hasRole(string|array $roles): bool
    {
        if (!$this->check()) { return false; }
        $roles = is_array($roles) ? $roles : [$roles];
        return in_array($this->role(), $roles, true);
    }

    public function requireRole(string|array $roles): void
    {
        if (!$this->check()) {
            flash('warning', 'Please log in to continue.');
            redirect('login');
        }
        if (!$this->hasRole($roles)) {
            http_response_code(403);
            view('errors.403', [], 'error');
            exit;
        }
    }

    /** Permission stored in role_permissions; super admins always pass. */
    public function hasPermission(string $slug): bool
    {
        if (!$this->check()) { return false; }
        if ($this->role() === 'super_admin') { return true; }
        try {
            return (int) DB::scalar(
                'SELECT COUNT(*) FROM role_permissions rp
                 JOIN permissions p ON p.id=rp.permission_id
                 JOIN roles r ON r.id=rp.role_id
                 WHERE r.slug=? AND p.slug=?',
                [$this->role(), $slug]
            ) > 0;
        } catch (Throwable) {
            return false;
        }
    }

    public function requirePermission(string $slug): void
    {
        if (!$this->check()) {
            flash('warning', 'Please log in to continue.');
            redirect('login');
        }
        if (!$this->hasPermission($slug)) {
            http_response_code(403);
            view('errors.403', ['message' => 'Your role does not have permission for this module.'], 'error');
            exit;
        }
    }

    /** @return array{success:bool,message:string} */
    public function attempt(string $email, string $password): array
    {
        $email = strtolower(trim($email));
        $password = trim($password);
        $ip = $_SERVER['REMOTE_ADDR'] ?? 'unknown';

        $lock = DB::one(
            'SELECT attempts, locked_until FROM login_attempts WHERE email = ? AND ip_address = ? LIMIT 1',
            [$email, $ip]
        );
        if ($lock && $lock['locked_until'] && strtotime($lock['locked_until']) > time()) {
            $mins = (int) ceil((strtotime($lock['locked_until']) - time()) / 60);
            return ['success' => false, 'message' => "Too many failed attempts. Try again in {$mins} minute(s)."];
        }

        $user = DB::one(
            'SELECT u.*, r.slug AS role_slug FROM users u
             LEFT JOIN roles r ON r.id = u.role_id
             WHERE u.email = ? LIMIT 1',
            [$email]
        );

        if (!$user || !password_verify($password, $user['password_hash'])) {
            $this->recordFailure($email, $ip);
            return ['success' => false, 'message' => 'Invalid email or password.'];
        }
        if ($user['status'] !== 'active') {
            return ['success' => false, 'message' => 'This account is not active. Contact the academy.'];
        }

        DB::query('DELETE FROM login_attempts WHERE email = ? AND ip_address = ?', [$email, $ip]);
        $this->login($user);
        return ['success' => true, 'message' => 'Welcome back!'];
    }

    private function recordFailure(string $email, string $ip): void
    {
        // Atomic upsert: the unique (email, ip_address) key makes concurrent
        // failures increment the same counter instead of creating duplicate rows.
        DB::query(
            'INSERT INTO login_attempts (email, ip_address, attempts, locked_until, last_attempt, created_at)
             VALUES (?, ?, 1, NULL, NOW(), NOW())
             ON DUPLICATE KEY UPDATE
               attempts = IF(locked_until IS NOT NULL AND locked_until < NOW(), 1, attempts + 1),
               locked_until = IF(attempts >= 5, DATE_ADD(NOW(), INTERVAL 15 MINUTE), NULL),
               last_attempt = NOW()',
            [$email, $ip]
        );
    }

    public function login(array $user): void
    {
        session_regenerate_id(true);
        $_SESSION['user_id'] = (int) $user['id'];
        $_SESSION['logged_in_at'] = time();
        $this->user = null;
        $this->loaded = false;
        log_activity('login', 'auth', 'User logged in: ' . $user['email']);
    }

    public function logout(): void
    {
        if ($this->id()) {
            log_activity('logout', 'auth', 'User logged out');
        }
        $_SESSION = [];
        if (ini_get('session.use_cookies')) {
            $p = session_get_cookie_params();
            setcookie(session_name(), '', time() - 42000, $p['path'], $p['domain'], $p['secure'], $p['httponly']);
        }
        session_destroy();
        $this->user = null;
        $this->loaded = false;
    }
}
