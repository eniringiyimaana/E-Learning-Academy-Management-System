<?php
/**
 * Temporary deployment diagnostic. Upload to the web root, open in a browser,
 * verify the results, then DELETE this file.
 *
 * This version reports the real PDO error and shows masked config values so a
 * failed connection can be diagnosed without exposing the password.
 */
header('Content-Type: text/plain; charset=utf-8');

echo "YCBN Career & Leadership Academy - deployment check\n";
echo str_repeat('=', 58) . "\n\n";

printf("PHP version       : %s\n", PHP_VERSION);
printf("Server software   : %s\n", $_SERVER['SERVER_SOFTWARE'] ?? 'unknown');

$required = ['pdo_mysql', 'mbstring', 'openssl', 'gd', 'fileinfo'];
foreach ($required as $extension) {
    printf("Extension %-10s: %s\n", $extension, extension_loaded($extension) ? 'OK' : 'MISSING');
}

echo "\n";
$lock = __DIR__ . '/storage/installed.lock';
printf("Installer lock    : %s\n", file_exists($lock) ? 'present' : 'MISSING');
printf("storage writable  : %s\n", is_writable(__DIR__ . '/storage') ? 'yes' : 'NO');
printf("uploads writable  : %s\n", is_writable(__DIR__ . '/public/uploads') ? 'yes' : 'NO');

$configFile = __DIR__ . '/config/database.php';
echo "\n";
if (!file_exists($configFile)) {
    echo "Config file       : MISSING - upload config/database.php\n";
    echo "If everything above is OK, delete this file (server-check.php).\n";
    exit;
}

$cfg = require $configFile;
printf("Config host       : %s\n", $cfg['host'] ?? '(missing)');
printf("Config database   : %s\n", $cfg['dbname'] ?? '(missing)');
printf("Config user       : %s\n", $cfg['user'] ?? '(missing)');
printf("Config password   : %s\n", empty($cfg['pass']) ? '(empty)' : 'set (' . strlen((string) $cfg['pass']) . ' chars)');

$placeholders = false;
foreach (['host', 'dbname', 'user', 'pass'] as $key) {
    if (is_string($cfg[$key] ?? '') && str_contains($cfg[$key], 'XXXX')) { $placeholders = true; }
}
if ($placeholders) {
    echo "Config warning    : placeholder values are still present in config/database.php.\n";
}

echo "\n";
$dsn = sprintf(
    'mysql:host=%s;port=%s;dbname=%s;charset=%s',
    $cfg['host'] ?? '', $cfg['port'] ?? '3306', $cfg['dbname'] ?? '', $cfg['charset'] ?? 'utf8mb4'
);
$options = ($cfg['options'] ?? []) + [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION, PDO::ATTR_TIMEOUT => 12];

try {
    $pdo = new PDO($dsn, (string) ($cfg['user'] ?? ''), (string) ($cfg['pass'] ?? ''), $options);
    printf("Database connect  : OK (server %s)\n", $pdo->query('SELECT VERSION()')->fetchColumn());
    $stmt = $pdo->query('SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE()');
    $tables = (int) $stmt->fetchColumn();
    printf("Tables found      : %d\n", $tables);
    if ($tables < 30) {
        echo "WARNING           : fewer than 30 tables - import schema.sql then seed.sql in phpMyAdmin.\n";
    } else {
        $name = $pdo->query("SELECT `value` FROM academy_settings WHERE `key`='site_name' LIMIT 1")->fetchColumn();
        printf("Configured name   : %s\n", $name ?: '(not set)');
    }
} catch (Throwable $e) {
    echo "Database connect  : FAILED\n";
    echo 'Real error        : ' . $e->getMessage() . "\n";
    echo "Check the exact host/database/user/password in InfinityFree > MySQL Databases.\n";
}

echo "\n";
echo "If everything above is OK, delete this file (server-check.php).\n";
