<?php
/**
 * TEMPORARY credential probe. Upload to web root, open once, then DELETE.
 * Tests the configured MySQL credentials against the configured host and
 * reports the exact error for each variant. Never prints the password.
 */
header('Content-Type: text/plain; charset=utf-8');

$cfg = require __DIR__ . '/config/database.php';

$host    = $cfg['host'];
$port    = $cfg['port'] ?? '3306';
$dbname  = $cfg['dbname'];
$user    = $cfg['user'];
$pass    = (string) $cfg['pass'];

echo "Configured: host=$host port=$port db=$dbname user=$user passlen=" . strlen($pass) . "\n\n";

echo "=== DNS resolution of host ===\n";
$ip = gethostbyname($host);
printf("gethostbyname(%s) = %s %s\n", $host, $ip, ($ip === $host ? '(NOT RESOLVED)' : ''));
$recs = @dns_get_record($host, DNS_A);
if ($recs) {
    foreach ($recs as $r) { printf("  A record: %s\n", $r['ip'] ?? '?'); }
} else {
    echo "  no A records\n";
}

echo "\n=== Raw socket connect to host:port ===\n";
$errno = 0; $errstr = '';
$sock = @fsockopen($host, (int) $port, $errno, $errstr, 12);
if ($sock) {
    echo "TCP connect: OK\n";
    $greeting = fread($sock, 512);
    echo "Server greeting: " . str_replace("\0", ' ', substr(trim((string) $greeting), 0, 120)) . "\n";
    fclose($sock);
} else {
    echo "TCP connect: FAILED ($errno $errstr)\n";
}

echo "\n=== PDO connection attempts ===\n";
$attempts = [
    'configured'      => [$host, $port, $dbname, $user, $pass],
    'empty password'  => [$host, $port, $dbname, $user, ''],
    'as host db'      => [$host, $port, $dbname, $user . '_' . $dbname, $pass],
    'localhost'       => ['localhost', $port, $dbname, $user, $pass],
    '127.0.0.1'       => ['127.0.0.1', $port, $dbname, $user, $pass],
];

foreach ($attempts as $label => $a) {
    list($h, $p, $d, $u, $pw) = $a;
    $dsn = sprintf('mysql:host=%s;port=%s;dbname=%s;charset=utf8mb4', $h, $p, $d);
    try {
        $pdo = new PDO($dsn, $u, $pw, [
            PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_TIMEOUT => 10,
        ]);
        printf("%-16s => CONNECTED (server %s)\n", $label, $pdo->query('SELECT VERSION()')->fetchColumn());
    } catch (Throwable $e) {
        printf("%-16s => %s\n", $label, $e->getMessage());
    }
}

echo "\n=== Can we reach a database at all (no db selected)? ===\n";
try {
    $pdo = new PDO(sprintf('mysql:host=%s;port=%s;charset=utf8mb4', $host, $port), $user, $pass, [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_TIMEOUT => 10,
    ]);
    $rows = $pdo->query('SHOW DATABASES')->fetchAll(PDO::FETCH_COLUMN);
    echo "databases visible: " . implode(', ', $rows) . "\n";
} catch (Throwable $e) {
    echo 'no-db connect: ' . $e->getMessage() . "\n";
}

echo "\nDELETE THIS FILE WHEN DONE.\n";
