<?php
use App\Core\Auth;
use App\Core\DB;

/* --------------------------------------------------------------------------
 | Configuration
 | ------------------------------------------------------------------------ */
if (!function_exists('config')) {
    function config(string $key, mixed $default = null): mixed
    {
        static $cfg = null;
        if ($cfg === null) {
            $cfg = [
                'app' => require ROOT . '/config/app.php',
                'database' => require ROOT . '/config/database.php',
            ];
        }
        $parts = explode('.', $key);
        $value = $cfg;
        foreach ($parts as $part) {
            if (!is_array($value) || !array_key_exists($part, $value)) {
                return $default;
            }
            $value = $value[$part];
        }
        return $value;
    }
}

if (!function_exists('env')) {
    function env(string $key, mixed $default = null): mixed
    {
        $v = getenv($key);
        return $v === false ? $default : $v;
    }
}

/* --------------------------------------------------------------------------
 | URLs and routing
 | ------------------------------------------------------------------------ */
if (!function_exists('url')) {
    function url(string $path = ''): string
    {
        return BASE_PATH . '/' . ltrim($path, '/');
    }
}

if (!function_exists('route')) {
    function route(string $name, array $params = []): string
    {
        $parts = explode('&', $name);
        $name = array_shift($parts);
        foreach ($parts as $part) {
            [$key, $value] = array_pad(explode('=', $part, 2), 2, '');
            $params[$key] = urldecode($value);
        }
        $query = array_merge(['r' => $name], $params);
        return url('index.php?' . http_build_query($query));
    }
}

if (!function_exists('current_route')) {
    function current_route(): string
    {
        return trim((string) ($_GET['r'] ?? 'home'), '/') ?: 'home';
    }
}

if (!function_exists('query_value')) {
    function query_value(string $key, string $default = ''): string
    {
        $value = $_GET[$key] ?? $default;
        return is_scalar($value) ? trim((string) $value) : $default;
    }
}

if (!function_exists('query_params_except')) {
    /**
     * Copy the current query string for table links, dropping routing,
     * CSRF and all page params (each table sets its own page number).
     */
    function query_params_except(array $except = []): array
    {
        $out = [];
        foreach ($_GET as $key => $value) {
            if (!is_string($key) || in_array($key, $except, true)) { continue; }
            if ($key === 'r' || $key === '_token' || $key === 'csrf_retry') { continue; }
            if ($key === 'page' || str_ends_with($key, '_page')) { continue; }
            if (is_scalar($value)) { $out[$key] = (string) $value; }
        }
        return $out;
    }
}

if (!function_exists('dashboard_route')) {
    function dashboard_route(): string
    {
        $role = auth()->role();
        return match ($role) {
            'super_admin' => 'admin/dashboard',
            'parent' => 'parent/dashboard',
            default => $role . '/dashboard',
        };
    }
}

if (!function_exists('asset')) {
    function asset(string $path): string
    {
        return ASSET_BASE . '/assets/' . ltrim($path, '/');
    }
}

if (!function_exists('upload_url')) {
    function upload_url(string $path): string
    {
        return ASSET_BASE . '/' . ltrim($path, '/');
    }
}

if (!function_exists('redirect')) {
    function redirect(string $target, bool $isRoute = true): never
    {
        $location = $isRoute ? route($target) : $target;
        if (!headers_sent()) {
            header('Location: ' . $location);
        } else {
            echo '<script>window.location.href=' . json_encode($location) . ';</script>';
        }
        exit;
    }
}

if (!function_exists('is_post')) {
    function is_post(): bool { return ($_SERVER['REQUEST_METHOD'] ?? 'GET') === 'POST'; }
}

/* --------------------------------------------------------------------------
 | Rendering
 | ------------------------------------------------------------------------ */
if (!function_exists('e')) {
    function e(mixed $value): string
    {
        return htmlspecialchars((string) $value, ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8');
    }
}

if (!function_exists('intake_dates')) {
    /** Current Academy holiday intake dates. Change here to update the whole site. */
    function intake_dates(): string
    {
        return '13 December 2026 – 31 January 2027';
    }
}

if (!function_exists('intake_dates_short')) {
    /** Compact form of the current intake dates, for badges and chips. */
    function intake_dates_short(): string
    {
        return '13 Dec 2026 – 31 Jan 2027';
    }
}

if (!function_exists('view')) {
    function view(string $name, array $data = [], string $layout = 'public'): void
    {
        $file = ROOT . '/resources/views/' . str_replace('.', '/', $name) . '.php';
        if (!file_exists($file)) {
            throw new RuntimeException("View not found: {$name}");
        }
        extract($data, EXTR_SKIP);
        ob_start();
        require $file;
        $content = ob_get_clean();
        $layoutFile = ROOT . '/resources/views/layouts/' . $layout . '.php';
        if (!file_exists($layoutFile)) {
            throw new RuntimeException("Layout not found: {$layout}");
        }
        require $layoutFile;
    }
}

if (!function_exists('partial')) {
    function partial(string $name, array $data = []): void
    {
        $file = ROOT . '/resources/views/components/' . $name . '.php';
        if (!file_exists($file)) { return; }
        extract($data, EXTR_SKIP);
        require $file;
    }
}

if (!function_exists('learning_areas')) {
    /**
     * The Academy's learning areas, in teaching order.
     * Cached per request so a page that renders the footer and the areas
     * block does not query twice.
     */
    function learning_areas(int $limit = 0): array
    {
        static $cache = [];
        if (!isset($cache[$limit])) {
            $sql = 'SELECT id, name, slug, description, icon, sort_order FROM course_categories
                    WHERE status="active" ORDER BY sort_order';
            if ($limit > 0) { $sql .= ' LIMIT ' . $limit; }
            $cache[$limit] = \App\Core\DB::all($sql);
        }
        return $cache[$limit];
    }
}

if (!function_exists('old')) {
    function old(string $key, string $default = ''): string
    {
        return e($_SESSION['old'][$key] ?? $default);
    }
}

if (!function_exists('errors')) {
    function errors(): array
    {
        return $_SESSION['validation_errors'] ?? [];
    }
}

if (!function_exists('flash')) {
    function flash(string $type, string $message): void
    {
        $_SESSION['flash'][] = ['type' => $type, 'message' => $message];
    }

    function flash_messages(): array
    {
        $messages = $_SESSION['flash'] ?? [];
        unset($_SESSION['flash']);
        return $messages;
    }
}

/* --------------------------------------------------------------------------
 | CSRF
 | ------------------------------------------------------------------------ */
if (!function_exists('csrf_token')) {
    function csrf_token(): string
    {
        if (empty($_SESSION['_csrf'])) {
            try {
                $_SESSION['_csrf'] = bin2hex(random_bytes(32));
            } catch (Exception) {
                $_SESSION['_csrf'] = sha1(uniqid('academy', true));
            }
        }
        return $_SESSION['_csrf'];
    }

    function csrf_field(): string
    {
        return '<input type="hidden" name="_token" value="' . csrf_token() . '">';
    }

    function csrf_valid(?string $token = null): bool
    {
        $token ??= $_POST['_token'] ?? $_SERVER['HTTP_X_CSRF_TOKEN'] ?? '';
        return is_string($token) && hash_equals($_SESSION['_csrf'] ?? '', $token);
    }
}

/* --------------------------------------------------------------------------
 | Authentication and authorization
 | ------------------------------------------------------------------------ */
if (!function_exists('auth')) {
    function auth(): Auth { return Auth::instance(); }
    function user(): ?array { return auth()->user(); }
    function role_is(string ...$roles): bool { return auth()->hasRole($roles); }
    function require_role(string ...$roles): void { auth()->requireRole($roles); }
}

if (!function_exists('setting')) {
    function setting(string $key, string $default = ''): string
    {
        static $cache = [];
        if (!array_key_exists($key, $cache)) {
            try {
                $row = DB::one('SELECT `value` FROM academy_settings WHERE `key` = ? LIMIT 1', [$key]);
                $cache[$key] = $row['value'] ?? $default;
            } catch (Throwable) {
                $cache[$key] = $default;
            }
        }
        return (string) $cache[$key];
    }
}

if (!function_exists('log_activity')) {
    function log_activity(string $action, string $module = 'system', string $description = '', string $severity = 'info'): void
    {
        try {
            DB::query(
                'INSERT INTO activity_logs (user_id, action, module, description, severity, ip_address, user_agent, created_at) VALUES (?,?,?,?,?,?,?,NOW())',
                [
                    auth()->id(),
                    $action,
                    $module,
                    mb_substr($description, 0, 500),
                    $severity,
                    $_SERVER['REMOTE_ADDR'] ?? null,
                    mb_substr($_SERVER['HTTP_USER_AGENT'] ?? '', 0, 250),
                ]
            );
        } catch (Throwable) {
            // Logging must never break a request.
        }
    }
}

/* --------------------------------------------------------------------------
 | Notifications, email queue, permissions and translation
 | ------------------------------------------------------------------------ */
if (!function_exists('queue_email')) {
    function queue_email(string $to, string $subject, string $body, ?int $userId = null, ?string $sendAt = null): bool
    {
        try {
            DB::query(
                'INSERT INTO email_queue (user_id,to_email,subject,body,status,send_at,created_at) VALUES (?,?,?,?, "pending", ?, NOW())',
                [$userId, $to, mb_substr($subject, 0, 190), $body, $sendAt]
            );
            return true;
        } catch (Throwable) {
            return false;
        }
    }
}

if (!function_exists('notify_user')) {
    function notify_user(int $userId, string $title, string $body, string $type, string $link, bool $email = true): void
    {
        try {
            DB::query(
                'INSERT INTO notifications (user_id,title,body,type,link,created_at) VALUES (?,?,?,?,?,NOW())',
                [$userId, $title, $body, $type, $link]
            );
        } catch (Throwable) {
            return;
        }
        if ($email && config('app.mail.enabled', false)) {
            $user = DB::one('SELECT email FROM users WHERE id=?', [$userId]);
            if ($user) { queue_email($user['email'], $title, $body, $userId); }
        }
    }
}

if (!function_exists('can')) {
    function can(string $slug): bool { return auth()->hasPermission($slug); }
}

if (!function_exists('current_locale')) {
    function current_locale(): string
    {
        $locale = $_SESSION['locale'] ?? (user()['language'] ?? config('app.i18n.default', 'en'));
        $available = array_keys(config('app.i18n.available', ['en' => 'English']));
        return in_array($locale, $available, true) ? (string) $locale : 'en';
    }
}

if (!function_exists('t')) {
    function t(string $key, ?string $fallback = null): string
    {
        static $cache = [];
        $locale = current_locale();
        if (!array_key_exists($locale, $cache)) {
            $cache[$locale] = [];
            try {
                foreach (DB::all('SELECT `key`, value FROM translations WHERE locale=?', [$locale]) as $row) {
                    $cache[$locale][$row['key']] = $row['value'];
                }
            } catch (Throwable) {
                $cache[$locale] = [];
            }
        }
        return $cache[$locale][$key] ?? $fallback ?? $key;
    }
}

if (!function_exists('grade_letter')) {
    function grade_letter(float $score, float $max): string
    {
        if ($max <= 0) { return '—'; }
        $pct = $score / $max * 100;
        return match (true) {
            $pct >= 90 => 'A', $pct >= 80 => 'B', $pct >= 70 => 'C',
            $pct >= 60 => 'D', $pct >= 50 => 'P', default => 'F',
        };
    }
}

/* --------------------------------------------------------------------------
 | Formatting helpers
 | ------------------------------------------------------------------------ */
if (!function_exists('money')) {
    function money(mixed $amount, bool $withSymbol = true): string
    {
        $number = number_format((float) $amount, 0);
        return $withSymbol ? 'UGX ' . $number : $number;
    }
}

if (!function_exists('date_fmt')) {
    function date_fmt(?string $date, bool $withTime = false): string
    {
        if (!$date || $date === '0000-00-00 00:00:00') { return '—'; }
        $ts = strtotime($date);
        return $ts ? date($withTime ? 'd M Y, H:i' : 'd M Y', $ts) : '—';
    }
}

if (!function_exists('time_ago')) {
    function time_ago(?string $date): string
    {
        if (!$date) { return '—'; }
        $diff = time() - strtotime($date);
        if ($diff < 60)    { return 'just now'; }
        if ($diff < 3600)  { return floor($diff / 60) . ' min ago'; }
        if ($diff < 86400) { return floor($diff / 3600) . ' hr ago'; }
        if ($diff < 604800){ return floor($diff / 86400) . ' days ago'; }
        return date_fmt($date);
    }
}

if (!function_exists('str_slug')) {
    function str_slug(string $text): string
    {
        $text = strtolower(trim($text));
        $text = preg_replace('/[^a-z0-9]+/', '-', $text) ?? '';
        return trim($text, '-');
    }
}

if (!function_exists('str_random')) {
    function str_random(int $length = 16): string
    {
        return substr(bin2hex(random_bytes((int) ceil($length / 2))), 0, $length);
    }
}

if (!function_exists('initials')) {
    function initials(string $name): string
    {
        $parts = preg_split('/\s+/', trim($name)) ?: [];
        $out = '';
        foreach (array_slice($parts, 0, 2) as $part) { $out .= strtoupper($part[0] ?? ''); }
        return $out ?: '?';
    }
}

if (!function_exists('truncate')) {
    function truncate(?string $text, int $length = 120): string
    {
        $text = (string) $text;
        return mb_strlen($text) > $length ? mb_substr($text, 0, $length - 1) . '…' : $text;
    }
}

if (!function_exists('duration_text')) {
    function duration_text(int $minutes): string
    {
        if ($minutes < 60) { return $minutes . ' min'; }
        $h = intdiv($minutes, 60);
        $m = $minutes % 60;
        return $h . ' hr' . ($m ? ' ' . $m . ' min' : '');
    }
}

if (!function_exists('percent')) {
    function percent(int $done, int $total): int
    {
        return $total > 0 ? min(100, max(0, (int) round($done / $total * 100))) : 0;
    }
}

if (!function_exists('status_badge')) {
    function status_badge(string $status): string
    {
        $map = [
            'active' => 'bg-emerald-50 text-emerald-700 ring-emerald-200',
            'approved' => 'bg-emerald-50 text-emerald-700 ring-emerald-200',
            'confirmed' => 'bg-emerald-50 text-emerald-700 ring-emerald-200',
            'passed' => 'bg-emerald-50 text-emerald-700 ring-emerald-200',
            'published' => 'bg-emerald-50 text-emerald-700 ring-emerald-200',
            'completed' => 'bg-sky-50 text-sky-700 ring-sky-200',
            'pending' => 'bg-amber-50 text-amber-700 ring-amber-200',
            'submitted' => 'bg-amber-50 text-amber-700 ring-amber-200',
            'in_review' => 'bg-amber-50 text-amber-700 ring-amber-200',
            'suspended' => 'bg-rose-50 text-rose-700 ring-rose-200',
            'rejected' => 'bg-rose-50 text-rose-700 ring-rose-200',
            'failed' => 'bg-rose-50 text-rose-700 ring-rose-200',
            'revoked' => 'bg-rose-50 text-rose-700 ring-rose-200',
            'draft' => 'bg-slate-100 text-slate-600 ring-slate-200',
            'unpublished' => 'bg-slate-100 text-slate-600 ring-slate-200',
        ];
        $class = $map[$status] ?? 'bg-slate-100 text-slate-600 ring-slate-200';
        return '<span class="inline-flex items-center rounded-full px-2.5 py-0.5 text-xs font-semibold ring-1 ring-inset ' . $class . '">' . e(ucwords(str_replace('_', ' ', $status))) . '</span>';
    }
}

/* --------------------------------------------------------------------------
 | Icons — inline SVG, zero network dependency
 | ------------------------------------------------------------------------ */
if (!function_exists('icon')) {
    function icon(string $name, string $class = 'w-5 h-5'): string
    {
        $paths = [
            'home'       => '<path d="M3 10.5 12 3l9 7.5"/><path d="M5 9.5V21h14V9.5"/><path d="M9 21v-6h6v6"/>',
            'book'       => '<path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/>',
            'books'      => '<path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/><path d="M9 7h7M9 11h5"/>',
            'users'      => '<path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M22 21v-2a4 4 0 0 0-3-3.87M16 3.13a4 4 0 0 1 0 7.75"/>',
            'user'       => '<path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/>',
            'graduation' => '<path d="m2 9 10-5 10 5-10 5L2 9z"/><path d="M6 11v5c0 1.5 2.7 3 6 3s6-1.5 6-3v-5"/>',
            'chart'      => '<path d="M3 3v18h18"/><path d="m7 15 4-5 3 3 5-7"/>',
            'card'       => '<rect x="2" y="5" width="20" height="14" rx="2"/><path d="M2 10h20"/>',
            'award'      => '<circle cx="12" cy="8" r="6"/><path d="m8.5 13-1.5 8 5-3 5 3-1.5-8"/>',
            'bell'       => '<path d="M18 8a6 6 0 0 0-12 0c0 7-3 7-3 9h18c0-2-3-2-3-9"/><path d="M10 21h4"/>',
            'message'    => '<path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"/>',
            'setting'    => '<circle cx="12" cy="12" r="3"/><path d="M19.4 15a1.7 1.7 0 0 0 .34 1.88l.06.06a2 2 0 1 1-2.83 2.83l-.06-.06A1.7 1.7 0 0 0 15 19.4a1.7 1.7 0 0 0-1 1.56V21a2 2 0 1 1-4 0v-.1A1.7 1.7 0 0 0 9 19.4a1.7 1.7 0 0 0-1.88.34l-.06.06a2 2 0 1 1-2.83-2.83l.06-.06A1.7 1.7 0 0 0 4.6 15a1.7 1.7 0 0 0-1.56-1H3a2 2 0 1 1 0-4h.1A1.7 1.7 0 0 0 4.6 9a1.7 1.7 0 0 0-.34-1.88l-.06-.06a2 2 0 1 1 2.83-2.83l.06.06A1.7 1.7 0 0 0 9 4.6h.1A1.7 1.7 0 0 0 10 3.04V3a2 2 0 1 1 4 0v.1A1.7 1.7 0 0 0 15 4.6a1.7 1.7 0 0 0 1.88-.34l.06-.06a2 2 0 1 1 2.83 2.83l-.06.06A1.7 1.7 0 0 0 19.4 9v.1a1.7 1.7 0 0 0 1.56 1H21a2 2 0 1 1 0 4h-.1a1.7 1.7 0 0 0-1.5 1z"/>',
            'logout'     => '<path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/><path d="m16 17 5-5-5-5M21 12H9"/>',
            'plus'       => '<path d="M12 5v14M5 12h14"/>',
            'edit'       => '<path d="M12 20h9"/><path d="M16.5 3.5a2.1 2.1 0 0 1 3 3L7 19l-4 1 1-4z"/>',
            'trash'      => '<path d="M3 6h18M8 6V4h8v2M19 6l-1 14H6L5 6"/><path d="M10 11v6M14 11v6"/>',
            'eye'        => '<path d="M2 12s3.5-7 10-7 10 7 10 7-3.5 7-10 7-10-7-10-7z"/><circle cx="12" cy="12" r="3"/>',
            'check'      => '<path d="m20 6-11 11-5-5"/>',
            'x'          => '<path d="M18 6 6 18M6 6l12 12"/>',
            'search'     => '<circle cx="11" cy="11" r="7"/><path d="m20 20-4-4"/>',
            'menu'       => '<path d="M4 6h16M4 12h16M4 18h16"/>',
            'arrow-right'=> '<path d="M5 12h14M13 6l6 6-6 6"/>',
            'arrow-left' => '<path d="M19 12H5M11 18l-6-6 6-6"/>',
            'calendar'   => '<rect x="3" y="5" width="18" height="16" rx="2"/><path d="M16 3v4M8 3v4M3 10h18"/>',
            'clock'      => '<circle cx="12" cy="12" r="9"/><path d="M12 7v5l3 2"/>',
            'file'       => '<path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><path d="M14 2v6h6"/>',
            'video'      => '<rect x="2" y="6" width="14" height="12" rx="2"/><path d="m16 10 6-3v10l-6-3z"/>',
            'video-off'  => '<path d="M10.7 6H14a2 2 0 0 1 2 2v3.3M16 16v0a2 2 0 0 1-2 2H4a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2h1"/><path d="m16 10 6-3v10l-4-2M3 3l18 18"/>',
            'mic'        => '<rect x="9" y="2" width="6" height="12" rx="3"/><path d="M5 10a7 7 0 0 0 14 0M12 17v5M8 22h8"/>',
            'mic-off'    => '<path d="M9 9v2a3 3 0 0 0 5 2.2M15 10V5a3 3 0 0 0-5.8-1.1"/><path d="M5 10a7 7 0 0 0 10.8 5.9M19 10a7 7 0 0 1-.4 2.3M12 17v5M8 22h8M3 3l18 18"/>',
            'download'   => '<path d="M12 3v12m0 0 4-4m-4 4-4-4"/><path d="M4 17v2a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2v-2"/>',
            'upload'     => '<path d="M12 17V5m0 0 4 4m-4-4L8 9"/><path d="M4 17v2a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2v-2"/>',
            'lock'       => '<rect x="4" y="10" width="16" height="11" rx="2"/><path d="M8 10V7a4 4 0 0 1 8 0v3"/>',
            'mail'       => '<rect x="2" y="4" width="20" height="16" rx="2"/><path d="m3 6 9 7 9-7"/>',
            'phone'      => '<path d="M22 16.9v3a2 2 0 0 1-2.2 2 19.8 19.8 0 0 1-8.6-3.1 19.5 19.5 0 0 1-6-6A19.8 19.8 0 0 1 2.1 4.2 2 2 0 0 1 4.1 2h3a2 2 0 0 1 2 1.7c.1 1 .4 1.9.7 2.8a2 2 0 0 1-.5 2.1L8.1 9.9a16 16 0 0 0 6 6l1.3-1.2a2 2 0 0 1 2.1-.5c.9.3 1.8.6 2.8.7a2 2 0 0 1 1.7 2z"/>',
            'pin'        => '<path d="M20 10c0 6-8 12-8 12S4 16 4 10a8 8 0 1 1 16 0z"/><circle cx="12" cy="10" r="3"/>',
            'globe'      => '<circle cx="12" cy="12" r="9"/><path d="M3 12h18M12 3c2.5 2.7 3.7 5.7 3.7 9S14.5 18.3 12 21c-2.5-2.7-3.7-5.7-3.7-9S9.5 5.7 12 3z"/>',
            'star'       => '<path d="m12 2 3.1 6.3 6.9 1-5 4.9 1.2 6.8-6.2-3.3-6.2 3.3L7 14.2l-5-4.9 6.9-1z"/>',
            'chevron-down'=> '<path d="m6 9 6 6 6-6"/>',
            'chevron-right'=> '<path d="m9 6 6 6-6 6"/>',
            'filter'     => '<path d="M3 5h18l-7 8v6l-4 2v-8z"/>',
            'print'      => '<path d="M6 9V3h12v6M6 18H4a2 2 0 0 1-2-2v-5a2 2 0 0 1 2-2h16a2 2 0 0 1 2 2v5a2 2 0 0 1-2 2h-2"/><path d="M6 14h12v8H6z"/>',
            'shield'     => '<path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/><path d="m9 12 2 2 4-4"/>',
            'layer'      => '<path d="m12 2 9 5-9 5-9-5z"/><path d="m3 12 9 5 9-5M3 17l9 5 9-5"/>',
            'clipboard'  => '<rect x="5" y="4" width="14" height="18" rx="2"/><path d="M9 4V2h6v2M9 10h6M9 14h6"/>',
            'play'       => '<path d="m6 4 14 8-14 8z"/>',
            'spinner'    => '<path d="M21 12a9 9 0 1 1-6.2-8.6"/>',
            'key'        => '<circle cx="8" cy="15" r="4"/><path d="m10.8 12.2 8-8 2 2-2 2 1.5 1.5-2.5 2.5-1.5-1.5-2.5 2.5"/>',
            'briefcase'  => '<rect x="2" y="7" width="20" height="14" rx="2"/><path d="M8 7V5a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2M2 13h20"/>',
            'target'     => '<circle cx="12" cy="12" r="9"/><circle cx="12" cy="12" r="5"/><circle cx="12" cy="12" r="1"/>',
            'quote'      => '<path d="M7 17H4a2 2 0 0 1-2-2v-3a6 6 0 0 1 6-6v3a3 3 0 0 0-3 3h2zM18 17h-3a2 2 0 0 1-2-2v-3a6 6 0 0 1 6-6v3a3 3 0 0 0-3 3h2z"/>',
            'sparkles'   => '<path d="m12 3 1.9 5.1L19 10l-5.1 1.9L12 17l-1.9-5.1L5 10l5.1-1.9zM19 16l.9 2.1L22 19l-2.1.9L19 22l-.9-2.1L16 19l2.1-.9z"/>',
            'list'       => '<path d="M8 6h13M8 12h13M8 18h13M3 6h.01M3 12h.01M3 18h.01"/>',
            'grid'       => '<rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/><rect x="3" y="14" width="7" height="7"/><rect x="14" y="14" width="7" height="7"/>',
            'refresh'    => '<path d="M21 12a9 9 0 1 1-3-6.7L21 8"/><path d="M21 3v5h-5"/>',
            'warning'    => '<path d="M10.3 3.9 1.8 18a2 2 0 0 0 1.7 3h17a2 2 0 0 0 1.7-3L13.7 3.9a2 2 0 0 0-3.4 0z"/><path d="M12 9v4M12 17h.01"/>',
            'info'       => '<circle cx="12" cy="12" r="9"/><path d="M12 11v5M12 8h.01"/>',
            'check-circle'=> '<circle cx="12" cy="12" r="9"/><path d="m8 12 3 3 5-6"/>',
            'question'   => '<circle cx="12" cy="12" r="9"/><path d="M9.5 9a2.5 2.5 0 1 1 4 2c-.9.7-1.5 1.2-1.5 2.5M12 17h.01"/>',
            'clip'       => '<path d="m21 11-8 8a5 5 0 0 1-7-7l8-8a3.5 3.5 0 0 1 5 5l-8 8a2 2 0 0 1-3-3l7-7"/>',
            'send'       => '<path d="m22 2-7 20-4-9-9-4zM22 2 11 13"/>',
            'leaf'       => '<path d="M11 20A7 7 0 0 1 4 13c0-5 4-9 9-9h7v7c0 5-4 9-9 9z"/><path d="M4 21c0-6 4-10 10-12"/>',
            'coins'      => '<ellipse cx="9" cy="6" rx="6" ry="3"/><path d="M3 6v6c0 1.7 2.7 3 6 3s6-1.3 6-3V6"/><path d="M3 12v6c0 1.7 2.7 3 6 3 1.2 0 2.3-.2 3.2-.5"/><circle cx="17" cy="16" r="4"/>',
            'megaphone'  => '<path d="m3 11 18-7v16L3 13z"/><path d="M3 11v2a2 2 0 0 0 2 2h2v5H5a2 2 0 0 1-2-2z"/>',
            'route'      => '<circle cx="6" cy="19" r="3"/><circle cx="18" cy="5" r="3"/><path d="M9 19h6a4 4 0 0 0 0-8H9a4 4 0 0 1 0-8h6"/>',
        ];
        $path = $paths[$name] ?? $paths['info'];
        return '<svg xmlns="http://www.w3.org/2000/svg" class="' . e($class) . '" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">' . $path . '</svg>';
    }
}

/* --------------------------------------------------------------------------
 | Misc
 | ------------------------------------------------------------------------ */
if (!function_exists('json_response')) {
    function json_response(array $data, int $code = 200): never
    {
        http_response_code($code);
        header('Content-Type: application/json; charset=utf-8');
        echo json_encode($data, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
        exit;
    }
}

if (!function_exists('abort')) {
    function abort(int $code = 404, string $message = 'Page not found'): never
    {
        http_response_code($code);
        view('errors.' . $code, ['message' => $message], 'error');
        exit;
    }
}

if (!function_exists('safe_file_name')) {
    function safe_file_name(string $original): string
    {
        $ext = strtolower(pathinfo($original, PATHINFO_EXTENSION));
        $base = str_slug(pathinfo($original, PATHINFO_FILENAME));
        return ($base ?: 'file') . '-' . str_random(8) . ($ext ? '.' . $ext : '');
    }
}
