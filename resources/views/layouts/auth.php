<?php $app = config('app'); ?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title><?= e(($title ?? 'Welcome') . ' | ' . $app['name']) ?></title>
  <link rel="icon" type="image/png" href="<?= asset('images/favicon.png') ?>">
  <link rel="stylesheet" href="<?= asset('css/app.css') ?>">
  <link rel="stylesheet" href="<?= asset('fontawesome/css/all.min.css') ?>">
  <script defer src="<?= asset('js/app.js') ?>"></script>
</head>
<body class="min-h-screen bg-slate-50">
  <?php partial('flash'); ?>
  <?= $content ?>
</body>
</html>
