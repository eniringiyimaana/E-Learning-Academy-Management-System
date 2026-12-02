<?php
/**
 * One-time web installer.
 * After success a lock file is created and this page can no longer be reused.
 */
require __DIR__ . '/bootstrap.php';

$lockFile = ROOT . '/storage/installed.lock';
$alreadyInstalled = file_exists($lockFile);
$error = '';
$done = false;

/** Split a SQL file into statements without breaking quoted semicolons. */
function split_sql_file(string $sql): array
{
    $statements = [];
    $buffer = '';
    $quote = null;
    $length = strlen($sql);
    for ($i = 0; $i < $length; $i++) {
        $char = $sql[$i];
        if ($quote !== null) {
            $buffer .= $char;
            if ($char === '\\' && $i + 1 < $length) { $buffer .= $sql[++$i]; continue; }
            if ($char === $quote) { $quote = null; }
            continue;
        }
        if ($char === "'" || $char === '"') { $quote = $char; $buffer .= $char; continue; }
        if ($char === ';') { $statements[] = trim($buffer); $buffer = ''; continue; }
        $buffer .= $char;
    }
    if (trim($buffer) !== '') { $statements[] = trim($buffer); }
    return $statements;
}

if (!$alreadyInstalled && is_post()) {
    if (!csrf_valid()) {
        $error = 'Invalid security token. Please refresh the page.';
    } else {
        $cfg = require ROOT . '/config/database.php';
        try {
            // Connect without selecting a database so we can create it.
            $dsn = sprintf('mysql:host=%s;port=%s;charset=%s', $cfg['host'], $cfg['port'], $cfg['charset']);
            $pdo = new PDO($dsn, $cfg['user'], $cfg['pass'], [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION]);
            $pdo->exec('DROP DATABASE IF EXISTS `' . $cfg['dbname'] . '`');
            $pdo->exec('CREATE DATABASE `' . $cfg['dbname'] . '` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci');
            $pdo->exec('USE `' . $cfg['dbname'] . '`');

            foreach (['database/schema.sql', 'database/seed.sql', 'database/all_modules_upgrade.sql', 'database/message_threads_upgrade.sql'] as $file) {
                $sql = file_get_contents(ROOT . '/' . $file);
                $sql = preg_replace('/^\s*--.*$/m', '', $sql) ?? '';
                foreach (split_sql_file($sql) as $statement) {
                    if ($statement !== '') { $pdo->exec($statement); }
                }
            }

            $adminEmail = strtolower(trim($_POST['admin_email'] ?? 'admin@ycbn.org'));
            $adminPass  = (string) ($_POST['admin_password'] ?? '');
            if (!filter_var($adminEmail, FILTER_VALIDATE_EMAIL) || strlen($adminPass) < 8) {
                throw new RuntimeException('Provide a valid administrator email and a password of at least 8 characters.');
            }
            $stmt = $pdo->prepare('UPDATE users SET email = ?, password_hash = ? WHERE id = 1');
            $stmt->execute([$adminEmail, password_hash($adminPass, PASSWORD_BCRYPT)]);

            file_put_contents($lockFile, json_encode([
                'installed_at' => date('c'),
                'token' => bin2hex(random_bytes(16)),
                'database' => $cfg['dbname'],
            ], JSON_PRETTY_PRINT), LOCK_EX);

            // Reset the application session so the installer cannot be replayed.
            $_SESSION = [];
            session_destroy();
            $done = true;
        } catch (Throwable $e) {
            $error = 'Installation failed: ' . $e->getMessage();
        }
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Installation | YCBN Career & Leadership Academy</title>
  <link rel="stylesheet" href="<?= ASSET_BASE ?>/assets/css/app.css">
  <link rel="stylesheet" href="<?= ASSET_BASE ?>/fontawesome/css/all.min.css">
</head>
<body class="grid min-h-screen place-items-center bg-slate-100 p-5">
  <div class="w-full max-w-2xl">
    <div class="mb-6 text-center">
      <span class="mx-auto grid h-14 w-14 place-items-center rounded-2xl bg-brand-600 text-xl font-bold text-white">P</span>
      <h1 class="mt-4 text-2xl font-bold text-slate-900">YCBN Career & Leadership Academy Installer</h1>
      <p class="mt-1 text-sm text-slate-500">Local installation wizard</p>
    </div>

    <div class="card p-7 sm:p-9">
      <?php if ($done): ?>
        <div class="alert alert-success"><i class="fa-solid fa-circle-check mt-0.5"></i><div><strong>Installation complete.</strong><br>The database, demo content and administrator account are ready. This installer is now locked.</div></div>
        <a href="<?= ASSET_BASE ?>/index.php?r=login" class="btn-primary btn-block mt-7">Continue to login</a>
      <?php elseif ($alreadyInstalled): ?>
        <div class="alert alert-warning"><i class="fa-solid fa-lock mt-0.5"></i><div><strong>Already installed.</strong><br>This installer has been locked to prevent accidental reuse. Remove <code>storage/installed.lock</code> manually only if you intend to reinstall.</div></div>
        <a href="<?= ASSET_BASE ?>/index.php" class="btn-primary btn-block mt-7">Open the academy</a>
      <?php else: ?>
        <?php if ($error): ?><div class="alert alert-error mb-6"><?= icon('warning', 'mt-0.5 h-5 w-5 shrink-0') ?><span><?= e($error) ?></span></div><?php endif; ?>
        <div class="alert alert-info">
          <?= icon('info', 'mt-0.5 h-5 w-5 shrink-0') ?>
          <div>Database <strong><?= e($cfg['dbname']) ?></strong> will be created on <strong><?= e($cfg['host'] . ':' . $cfg['port']) ?></strong> as user <strong><?= e($cfg['user']) ?></strong>. Any existing database with this name will be recreated.</div>
        </div>
        <form method="post" class="mt-7 space-y-5" data-confirm="This will create and populate the academy database. Continue?">
          <?= csrf_field() ?>
          <div>
            <label class="form-label" for="admin_email">Super administrator email</label>
            <input class="form-input" type="email" id="admin_email" name="admin_email" value="admin@ycbn.org" required>
          </div>
          <div>
            <label class="form-label" for="admin_password">Super administrator password</label>
            <input class="form-input" type="password" id="admin_password" name="admin_password" minlength="8" value="" required>
            <p class="mt-1 text-xs text-slate-400">Minimum 8 characters. Store this password securely.</p>
          </div>
          <button class="btn-primary btn-block" type="submit"><?= icon('download', 'h-4 w-4') ?> Install Academy</button>
        </form>
      <?php endif; ?>
    </div>
    <p class="mt-5 text-center text-xs text-slate-400">Ensure Apache and MySQL are running before installing.</p>
  </div>
</body>
</html>
