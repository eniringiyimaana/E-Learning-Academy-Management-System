<?php
/**
 * TEMPORARY credential probe v2. Upload to web root, open once, then DELETE.
 * Tries a matrix of plausible MySQL credential shapes so the exact accepted
 * combination is identified automatically. Never prints any password.
 */
header('Content-Type: text/plain; charset=utf-8');

$cfg = require __DIR__ . '/config/database.php';

$host   = $cfg['host'];
$port   = $cfg['port'] ?? '3306';
$dbname = $cfg['dbname'];
$user   = $cfg['user'];
$pass   = (string) $cfg['pass'];

echo "Configured: host=$host port=$port db=$dbname user=$user passlen=" . strlen($pass) . "\n\n";

/** Try one credential set; return null on success or the error string. */
function try_pdo(string $h, string $p, string $d, string $u, string $pw): ?string
{
    $dsn = sprintf('mysql:host=%s;port=%s;charset=utf8mb4', $h, $p);
    if ($d !== '') { $dsn .= ';dbname=' . $d; }
    try {
        $pdo = new PDO($dsn, $u, $pw, [
            PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_TIMEOUT => 12,
        ]);
        $version = $pdo->query('SELECT VERSION()')->fetchColumn();
        $dbs = $pdo->query('SHOW DATABASES')->fetchAll(PDO::FETCH_COLUMN);
        return "CONNECTED (server $version)\n            databases: " . implode(', ', $dbs);
    } catch (Throwable $e) {
        return $e->getMessage();
    }
}

echo "=== CREDENTIAL MATRIX ===\n\n";

// The username with the account id stripped, and common per-database suffixes.
$userVariants = [
    'configured'          => $user,
    'no-if0-prefix'       => preg_replace('/^if0_/', '', $user),
    'uppercase'           => strtoupper($user),
    'db-suffix-underscore'=> $user . '_' . $dbname,
    'db-suffix-short'     => $user . '_ycbn',
];

$passVariants = [
    'configured'    => $pass,
    'empty'         => '',
];

$found = [];

foreach ($userVariants as $ulabel => $u) {
    foreach ($passVariants as $plabel => $pw) {
        $label = sprintf('%-22s / %-10s', $ulabel, $plabel);
        $res = try_pdo($host, $port, $dbname, $u, $pw);
        if (str_starts_with((string) $res, 'CONNECTED')) {
            echo "$label => SUCCESS\n            $res\n\n";
            $found[$ulabel . '/' . $plabel] = true;
        } else {
            // Keep the output readable: only show the error class, not every variant.
            echo "$label => FAILED (" . preg_replace('/\s+/', ' ', substr((string) $res, 0, 110)) . ")\n";
        }
    }
}

echo "\n=== TRYING THE MOST LIKELY SHAPE: username + database-specific password ===\n";
// InfinityFree sometimes derives the MySQL password from the account password.
// Try the password with common single-character transcription variants.
$transcripts = [
    'as-configured'   => $pass,
    'lower'           => strtolower($pass),
    'upper'           => strtoupper($pass),
    'no-digits'       => preg_replace('/[0-9]/', '', $pass),
    'digits-only'     => preg_replace('/[^0-9]/', '', $pass),
];

foreach ($transcripts as $tlabel => $pw) {
    if ($pw === '') { continue; }
    $res = try_pdo($host, $port, $dbname, $user, $pw);
    $label = sprintf('%-22s', $tlabel);
    if (str_starts_with((string) $res, 'CONNECTED')) {
        echo "$label => SUCCESS\n            $res\n\n";
    } else {
        echo "$label => FAILED (" . preg_replace('/\s+/', ' ', substr((string) $res, 0, 110)) . ")\n";
    }
}

echo "\n=== SUMMARY ===\n";
if ($found) {
    echo "WORKING COMBINATION FOUND. Update config/database.php with:\n";
    foreach (array_keys($found) as $k) { echo "  $k\n"; }
} else {
    echo "None of the tested combinations worked.\n";
    echo "=> The MySQL account or its password is not the one shown in the panel,\n";
    echo "   or the database has not been created/linked to this hosting account.\n";
    echo "   Action: InfinityFree > MySQL Databases > click 'phpMyAdmin' for\n";
    echo "   if0_43092861_ycbn_academy. If phpMyAdmin also refuses the login,\n";
    echo "   the account/password shown in the panel are not valid for MySQL.\n";
}

echo "\nDELETE THIS FILE WHEN DONE.\n";
