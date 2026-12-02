<?php
namespace App\Controllers;

use App\Core\Controller;
use App\Core\DB;
use App\Services\PasswordResetService;

final class AuthController extends Controller
{
    public function login(): void
    {
        if (is_post()) {
            $this->csrfOrFail();
            $result = auth()->attempt((string) ($_POST['email'] ?? ''), (string) ($_POST['password'] ?? ''));
            if (!$result['success']) {
                flash('error', $result['message']);
                $this->go('login');
            }
            flash('success', 'Welcome, ' . explode(' ', (string) user()['first_name'])[0] . '!');
            $this->go(dashboard_route());
        }
        $this->render('auth/login', ['title' => 'Student Login'], 'auth');
    }

    public function register(): void
    {
        if (is_post()) {
            $this->csrfOrFail();
            $source = $_POST;
            $source['email'] = strtolower(trim((string) ($source['email'] ?? '')));
            // Validator trims values, so normalise both passwords before the
            // match rule or a password with an outer space fails to register.
            $source['password'] = trim((string) ($source['password'] ?? ''));
            $source['password_confirm'] = trim((string) ($source['password_confirm'] ?? ''));
            $data = $this->validate([
                'first_name'      => 'required|min:2|max:80',
                'last_name'       => 'required|min:2|max:80',
                'email'           => 'required|email|max:150|unique:users,email',
                'phone'           => 'required|min:7|max:30',
                'password'        => 'required|min:8',
                'password_confirm'=> 'required|match:password',
            ], $source);
            if ($data) {
                DB::begin();
                try {
                    $roleId = (int) DB::scalar('SELECT id FROM roles WHERE slug="student" LIMIT 1');
                    $userId = DB::insert(
                        'INSERT INTO users (role_id,first_name,last_name,email,phone,password_hash,status,email_verified_at,created_at,updated_at)
                         VALUES (?,?,?,?,?,?,"active",NOW(),NOW(),NOW())',
                        [$roleId, $data['first_name'], $data['last_name'], strtolower($data['email']), $data['phone'], password_hash($data['password'], PASSWORD_BCRYPT)]
                    );
                    $year = date('Y');
                    $studentId = 'YCBN-ST-' . $year . '-' . str_pad($userId, 5, '0', STR_PAD_LEFT);
                    DB::query(
                        'INSERT INTO student_profiles (user_id,student_id,city,country,education_level,created_at,updated_at)
                         VALUES (?,?,?,?,?,NOW(),NOW())',
                        [$userId, $studentId, $_POST['city'] ?? '', $_POST['country'] ?? 'Uganda', $_POST['education_level'] ?? '']
                    );
                    DB::query(
                        'INSERT INTO notifications (user_id,title,body,type,link,created_at) VALUES (?,?,?,?,?,NOW())',
                        [$userId, 'Welcome to ' . config('app.name'), 'Your student account is ready. Browse the Academy programme and register today.', 'welcome', 'student/courses']
                    );
                    DB::commit();
                    log_activity('register', 'auth', 'New student registered: ' . $data['email']);
                    auth()->login(['id' => $userId, 'email' => $data['email']]);
                    flash('success', 'Your account has been created. Welcome to the academy!');
                    $this->go('student/dashboard');
                } catch (\Throwable $e) {
                    DB::rollback();
                    flash('error', 'Could not create your account. ' . (config('app.debug') ? $e->getMessage() : 'Please try again.'));
                }
            }
        }
        $this->render('auth/register', ['title' => 'Create Your Account'], 'auth');
    }

    public function forgotPassword(): void
    {
        $email = strtolower(trim((string) ($_POST['email'] ?? '')));
        $sent = false;
        $link = '';
        $mailSent = false;

        if (is_post()) {
            $this->csrfOrFail();
            $data = $this->validate(['email' => 'required|email|max:150'], ['email' => $email]);
            if ($data) {
                $recent = (int) DB::scalar(
                    'SELECT COUNT(*) FROM password_resets pr JOIN users u ON u.id=pr.user_id
                     WHERE u.email=? AND pr.requested_by IS NULL AND pr.created_at > DATE_SUB(NOW(), INTERVAL 10 MINUTE)',
                    [$data['email']]
                );
                if ($recent >= 3) {
                    flash('warning', 'Too many reset requests. Please wait a few minutes or contact the academy.');
                    $this->go('forgot-password');
                }

                $user = DB::one('SELECT id FROM users WHERE email=? LIMIT 1', [$data['email']]);
                if ($user) {
                    $reset = PasswordResetService::create((int) $user['id']);
                    if (!empty($reset['success'])) {
                        $sent = true;
                        $mailSent = PasswordResetService::sendEmail($reset);
                        // Local/demo installs have no mail server, so expose the
                        // one-time link only when debug mode is explicitly on.
                        if (config('app.debug')) {
                            $link = $reset['url'];
                        }
                        $_SESSION['password_reset_link'] = [
                            'email' => $data['email'],
                            'url' => $link,
                            'mail_sent' => $mailSent,
                        ];
                    }
                }
                // Always use the same message so the page cannot enumerate users.
                flash('success', 'If that email is registered, a reset link is ready. It expires in 30 minutes.');
                $this->go('forgot-password');
            }
        }

        $shown = $_SESSION['password_reset_link'] ?? null;
        unset($_SESSION['password_reset_link']);
        if ($shown) {
            $email = (string) ($shown['email'] ?? '');
            $sent = true;
            $link = (string) ($shown['url'] ?? '');
            $mailSent = (bool) ($shown['mail_sent'] ?? false);
        }

        $this->render('auth/forgot-password', [
            'title' => 'Forgot Password',
            'email' => $email,
            'sent' => $sent,
            'link' => $link,
            'mailSent' => $mailSent,
        ], 'auth');
    }

    public function resetPassword(): void
    {
        $token = is_post() ? (string) ($_POST['token'] ?? '') : query_value('token');
        $reset = PasswordResetService::findValid($token);
        if (!$reset) {
            flash('error', 'That reset link is invalid or has expired. Request a new one.');
            $this->go('forgot-password');
        }

        if (is_post()) {
            $this->csrfOrFail();
            $source = $_POST;
            $source['password'] = trim((string) ($source['password'] ?? ''));
            $source['password_confirm'] = trim((string) ($source['password_confirm'] ?? ''));
            $data = $this->validate([
                'password' => 'required|min:8',
                'password_confirm' => 'required|match:password',
            ], $source);
            if ($data) {
                $result = PasswordResetService::consume($token, $data['password']);
                if ($result['success']) {
                    flash('success', 'Password updated. You can now sign in.');
                    $this->go('login');
                }
                flash('error', $result['message']);
                $this->go('reset-password&token=' . urlencode($token));
            }
        }

        $this->render('auth/reset-password', [
            'title' => 'Choose a New Password',
            'token' => $token,
            'reset' => $reset,
        ], 'auth');
    }

    public function logout(): void
    {
        auth()->logout();
        flash('success', 'You have been signed out securely.');
        $this->go('home');
    }
}
