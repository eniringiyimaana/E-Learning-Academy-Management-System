<?php
/**
 * Application bootstrap. Included by every entry point.
 */
declare(strict_types=1);

define('ROOT', __DIR__);

$scriptName = str_replace('\\', '/', $_SERVER['SCRIPT_NAME'] ?? '/index.php');
$basePath   = rtrim(dirname($scriptName), '/');
if ($basePath === '.' || $basePath === '/') { $basePath = ''; }
define('BASE_PATH', $basePath);
define('ASSET_BASE', str_contains($scriptName, '/public/')
    ? $basePath
    : ($basePath !== '' ? $basePath . '/public' : '/public'));

require_once ROOT . '/app/Helpers/Helpers.php';
require_once ROOT . '/app/Core/DB.php';
require_once ROOT . '/app/Core/Model.php';
require_once ROOT . '/app/Core/Auth.php';
require_once ROOT . '/app/Core/Controller.php';
require_once ROOT . '/app/Core/Router.php';
require_once ROOT . '/app/Core/Validator.php';
require_once ROOT . '/app/Core/Upload.php';
require_once ROOT . '/app/Services/Pdf.php';

spl_autoload_register(static function (string $class): void {
    $prefix = 'App\\';
    if (strncmp($class, $prefix, strlen($prefix)) !== 0) { return; }
    $file = ROOT . '/app/' . str_replace('\\', '/', substr($class, strlen($prefix))) . '.php';
    if (is_file($file)) { require_once $file; }
});

$cfg = config('app');
date_default_timezone_set($cfg['timezone'] ?? 'UTC');
error_reporting(E_ALL);
ini_set('display_errors', ($cfg['debug'] ?? false) ? '1' : '0');
mb_internal_encoding('UTF-8');

session_name('ycbn_career_academy_v2');
session_set_cookie_params([
    'lifetime' => 0,
    // A fixed root path keeps the session cookie valid even when the project
    // lives in a folder whose name contains spaces (%20 in the URL).
    'path'     => '/',
    'httponly' => true,
    'samesite' => 'Lax',
    'secure'   => !empty($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off',
]);
if (session_status() === PHP_SESSION_NONE) { session_start(); }

// Security headers
if (!headers_sent()) {
    header('X-Content-Type-Options: nosniff');
    header('X-Frame-Options: SAMEORIGIN');
    header('Referrer-Policy: strict-origin-when-cross-origin');
    if (!empty($cfg['security']['force_https'])
        && empty($_SERVER['HTTPS'])
        && ($_SERVER['HTTP_X_FORWARDED_PROTO'] ?? '') !== 'https') {
        $host = $_SERVER['HTTP_HOST'] ?? '';
        if ($host !== '') {
            header('Location: https://' . $host . ($_SERVER['REQUEST_URI'] ?? '/'));
            exit;
        }
    }
}

$currentScript = basename($scriptName);
if (!file_exists(ROOT . '/storage/installed.lock') && $currentScript !== 'install.php') {
    header('Location: ' . BASE_PATH . '/install.php');
    exit;
}
