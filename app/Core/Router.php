<?php
namespace App\Core;

/**
 * Minimal, dependency-free router driven by ?r=route/name.
 */
final class Router
{
    public static function dispatch(array $routes): void
    {
        try {
            self::run($routes);
        } catch (\PDOException $e) {
            self::failDatabase($e);
        } catch (\Throwable $e) {
            self::failUnexpected($e);
        }
    }

    private static function run(array $routes): void
    {
        $route = trim((string) ($_GET['r'] ?? 'home'), '/');
        if ($route === '') { $route = 'home'; }

        $definition = $routes[$route] ?? null;
        if ($definition === null) {
            abort(404, 'The page you requested does not exist.');
        }

        [$handler, $middleware] = $definition;
        self::guard($middleware);

        [$class, $method] = explode('@', $handler, 2);
        $fqcn = 'App\\Controllers\\' . $class;
        if (!class_exists($fqcn) || !method_exists($fqcn, $method)) {
            abort(404, 'Controller action is unavailable.');
        }

        $controller = new $fqcn();
        $controller->{$method}();
    }

    /**
     * A database outage must not show visitors a blank 500. Render a clear
     * "temporarily unavailable" page that names the real cause for the
     * administrator when debug mode is on.
     */
    private static function failDatabase(\PDOException $e): void
    {
        $debug = (bool) config('app.debug', false);
        $detail = $debug
            ? $e->getMessage()
            : 'The academy database is not reachable right now. Please try again in a few minutes.';

        self::renderError(
            503,
            '503 — Temporarily unavailable',
            $detail,
            $debug ? 'Database error' : null
        );
    }

    private static function failUnexpected(\Throwable $e): void
    {
        $debug = (bool) config('app.debug', false);
        $detail = $debug
            ? $e->getMessage()
            : 'An unexpected error occurred while loading this page.';

        self::renderError(
            500,
            '500 — Something went wrong',
            $detail,
            $debug ? $e::class : null
        );
    }

    private static function renderError(int $code, string $title, string $message, ?string $technical): void
    {
        if (!headers_sent()) {
            http_response_code($code);
            header('Content-Type: text/html; charset=utf-8');
        }

        $viewFile = ROOT . '/resources/views/errors/' . $code . '.php';
        if (!is_file($viewFile)) {
            $viewFile = ROOT . '/resources/views/errors/404.php';
        }

        try {
            view('errors.' . (is_file($viewFile) ? basename($viewFile, '.php') : '404'),
                ['message' => $message, 'title' => $title, 'technical' => $technical], 'error');
            return;
        } catch (\Throwable) {
            // Rendering failed too — fall back to plain HTML so the visitor
            // still sees a readable message instead of a blank page.
        }

        echo '<!DOCTYPE html><html lang="en"><head><meta charset="utf-8">'
            . '<meta name="viewport" content="width=device-width, initial-scale=1">'
            . '<title>' . e($title) . '</title>'
            . '<style>body{font-family:system-ui,-apple-system,"Segoe UI",sans-serif;background:#f8fafc;color:#334155;'
            . 'display:flex;align-items:center;justify-content:center;min-height:100vh;margin:0;padding:24px}'
            . '.box{background:#fff;border:1px solid #e2e8f0;border-radius:16px;padding:40px;max-width:560px;text-align:center;'
            . 'box-shadow:0 10px 40px rgba(15,23,42,.06)}h1{margin:0 0 12px;font-size:22px;color:#0f172a}'
            . 'p{margin:0;line-height:1.7;font-size:15px}code{display:block;margin-top:16px;padding:12px;background:#f1f5f9;'
            . 'border-radius:10px;font-size:12px;text-align:left;white-space:pre-wrap;word-break:break-word;color:#475569}</style>'
            . '</head><body><div class="box"><h1>' . e($title) . '</h1><p>' . e($message) . '</p>'
            . ($technical ? '<code>' . e($technical) . '</code>' : '')
            . '</div></body></html>';
    }

    private static function guard(string $middleware): void
    {
        foreach (explode('|', $middleware) as $rule) {
            $rule = trim($rule);
            if ($rule === '' || $rule === 'public') { continue; }
            if ($rule === 'auth') {
                if (!auth()->check()) {
                    flash('warning', 'Please log in to access that page.');
                    redirect('login');
                }
                continue;
            }
            if ($rule === 'guest') {
                if (auth()->check()) {
                    redirect(dashboard_route());
                }
                continue;
            }
            if (str_starts_with($rule, 'role:')) {
                $roles = explode(',', substr($rule, 5));
                auth()->requireRole($roles);
                continue;
            }
            if (str_starts_with($rule, 'perm:')) {
                auth()->requirePermission(substr($rule, 5));
            }
        }
    }
}
