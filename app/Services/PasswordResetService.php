<?php
namespace App\Services;

use App\Core\DB;

/**
 * Single-use, time-limited password reset links.
 *
 * Only a SHA-256 hash of the random token is kept in the database, so a
 * database leak cannot be used to take over accounts. The raw token is shown
 * once to the administrator and is only emailed when mail is configured.
 */
final class PasswordResetService
{
    public static function create(int $userId, ?int $requestedBy = null): array
    {
        $user = DB::one('SELECT id, email, first_name FROM users WHERE id=? LIMIT 1', [$userId]);
        if (!$user) {
            return ['success' => false, 'message' => 'That user no longer exists.'];
        }

        $minutes = max(5, (int) config('app.password_reset.expire_minutes', 30));
        $expiresAt = date('Y-m-d H:i:s', strtotime('+' . $minutes . ' minutes'));
        $token = bin2hex(random_bytes(32));

        try {
            DB::begin();
            // A new link always invalidates any older, unused link for the user.
            DB::query('UPDATE password_resets SET used_at=NOW() WHERE user_id=? AND used_at IS NULL', [$userId]);
            DB::query(
                'INSERT INTO password_resets (user_id,token_hash,requested_by,ip_address,expires_at,created_at)
                 VALUES (?,?,?,?,?,NOW())',
                [
                    $userId,
                    hash('sha256', $token),
                    $requestedBy,
                    $_SERVER['REMOTE_ADDR'] ?? null,
                    $expiresAt,
                ]
            );
            DB::commit();
        } catch (\Throwable $e) {
            DB::rollback();
            return ['success' => false, 'message' => 'Could not create a reset link. ' . (config('app.debug') ? $e->getMessage() : 'Please try again.')];
        }

        log_activity('password_reset_request', 'auth', 'Password reset link created for user #' . $userId);

        return [
            'success' => true,
            'token' => $token,
            'url' => self::absoluteUrl($token),
            'expires_at' => $expiresAt,
            'user' => $user,
        ];
    }

    public static function findValid(string $token): ?array
    {
        if (!preg_match('/^[a-f0-9]{64}$/i', $token)) {
            return null;
        }
        return DB::one(
            'SELECT pr.*, u.email, u.first_name
             FROM password_resets pr JOIN users u ON u.id=pr.user_id
             WHERE pr.token_hash=? AND pr.used_at IS NULL AND pr.expires_at > NOW()
             LIMIT 1',
            [hash('sha256', strtolower($token))]
        );
    }

    public static function consume(string $token, string $password): array
    {
        $reset = self::findValid($token);
        if (!$reset) {
            return ['success' => false, 'message' => 'This reset link is invalid or has expired. Request a new one.'];
        }

        try {
            DB::begin();
            $claimed = DB::query(
                'UPDATE password_resets SET used_at=NOW() WHERE id=? AND used_at IS NULL AND expires_at > NOW()',
                [$reset['id']]
            );
            if ($claimed->rowCount() !== 1) {
                DB::rollback();
                return ['success' => false, 'message' => 'This reset link has already been used. Request a new one.'];
            }
            DB::query('UPDATE users SET password_hash=?, updated_at=NOW() WHERE id=?', [password_hash($password, PASSWORD_BCRYPT), $reset['user_id']]);
            // A successful reset also clears any failed-login lock for this email.
            DB::query('DELETE FROM login_attempts WHERE email=?', [$reset['email']]);
            DB::commit();
        } catch (\Throwable $e) {
            DB::rollback();
            return ['success' => false, 'message' => 'Could not reset the password. ' . (config('app.debug') ? $e->getMessage() : 'Please try again.')];
        }

        log_activity('password_reset', 'auth', 'Password reset completed for user #' . $reset['user_id']);
        return ['success' => true, 'email' => $reset['email']];
    }

    /** Optional PHP mail() delivery. Disabled by default on offline installs. */
    public static function sendEmail(array $reset): bool
    {
        if (!config('app.mail.enabled', false) || !function_exists('mail') || empty($reset['success'])) {
            return false;
        }

        $to = (string) $reset['user']['email'];
        if (!filter_var($to, FILTER_VALIDATE_EMAIL)) {
            return false;
        }

        $subject = '=' . '?' . 'UTF-8?' . 'B?' . base64_encode('Reset your ' . config('app.name') . ' password') . '?=';
        $message = "Hello " . $reset['user']['first_name'] . ",\n\n"
            . "Use this single-use link to choose a new password:\n"
            . $reset['url'] . "\n\n"
            . "It expires at " . $reset['expires_at'] . " and cannot be used twice.\n"
            . "If you did not request this, ignore the message.\n\n"
            . config('app.name');
        $headers = 'From: ' . setting('site_email', config('app.email', 'no-reply@localhost')) . "\r\n"
            . 'Content-Type: text/plain; charset=UTF-8' . "\r\n"
            . 'X-Mailer: PHP/' . PHP_VERSION;

        return @mail($to, $subject, $message, $headers);
    }

    /** Generic plain-text delivery used by the email queue. */
    public static function sendRaw(string $to, string $subject, string $body): bool
    {
        if (!filter_var($to, FILTER_VALIDATE_EMAIL) || !function_exists('mail')) { return false; }
        $headers = 'From: ' . setting('site_email', config('app.email', 'no-reply@localhost')) . "\r\n"
            . 'Content-Type: text/plain; charset=UTF-8' . "\r\n"
            . 'X-Mailer: PHP/' . PHP_VERSION;
        return @mail($to, $subject, $body, $headers);
    }

    private static function absoluteUrl(string $token): string
    {
        $scheme = (!empty($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off') ? 'https' : 'http';
        $host = preg_replace('/[^A-Za-z0-9.\-:]/', '', (string) ($_SERVER['HTTP_HOST'] ?? 'localhost'));
        return $scheme . '://' . $host . route('reset-password', ['token' => $token]);
    }
}
