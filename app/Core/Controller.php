<?php
namespace App\Core;

abstract class Controller
{
    protected function render(string $view, array $data = [], string $layout = 'public'): void
    {
        view($view, $data, $layout);
    }

    protected function go(string $route): never
    {
        redirect($route);
    }

    protected function json(array $data, int $code = 200): never
    {
        json_response($data, $code);
    }

    protected function csrfOrFail(): void
    {
        if (is_post() && csrf_valid()) { return; }

        // A stale token (browser Back button, expired session, installer reset)
        // should never be a dead end: refresh the same form with a new token.
        if (is_post()) {
            // Avoid an endless refresh loop if sessions are not persisting at all.
            if (($_GET['csrf_retry'] ?? '') === '1') {
                http_response_code(419);
                view('errors.419', [], 'error');
                exit;
            }
            csrf_token(); // force a fresh token into the session
            flash('warning', 'Your session expired while the form was open. Please try again with the refreshed form.');
            $params = $_GET;
            unset($params['_token'], $params['csrf_retry']);
            $route = (string) ($params['r'] ?? 'home');
            unset($params['r']);
            $params['csrf_retry'] = '1';
            redirect($route . '&' . http_build_query($params));
        }

        http_response_code(419);
        view('errors.419', [], 'error');
        exit;
    }

    protected function input(string $key, mixed $default = ''): mixed
    {
        return $_POST[$key] ?? $_GET[$key] ?? $default;
    }

    protected function int(string $key, int $default = 0): int
    {
        return (int) ($_GET[$key] ?? $_POST[$key] ?? $default);
    }

    /** Require a positive id in the request, or send the user back with a friendly flash. */
    protected function requireId(string $key, string $redirectRoute, string $message): int
    {
        $id = $this->int($key);
        if ($id <= 0) {
            flash('warning', $message);
            $this->go($redirectRoute);
        }
        return $id;
    }

    /** Return validated values or null (on failure, sets flash + old input). */
    protected function validate(array $rules, ?array $source = null): ?array
    {
        $result = Validator::make($source ?? $_POST, $rules);
        if ($result['errors']) {
            $_SESSION['old'] = $source ?? $_POST;
            $_SESSION['validation_errors'] = $result['errors'];
            flash('error', 'Please correct the highlighted fields.');
            return null;
        }
        unset($_SESSION['validation_errors'], $_SESSION['old']);
        return $result['values'];
    }

    protected function errors(): array
    {
        return $_SESSION['validation_errors'] ?? [];
    }
}
