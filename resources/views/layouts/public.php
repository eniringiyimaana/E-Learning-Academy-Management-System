<?php $app = config('app'); ?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <meta name="description" content="<?= e($description ?? $app['tagline']) ?>">
  <title><?= e(($title ?? 'Home') . ' | ' . $app['name']) ?></title>
  <link rel="icon" type="image/png" href="<?= asset('images/favicon.png') ?>">
  <link rel="stylesheet" href="<?= asset('css/app.css') ?>">
  <link rel="stylesheet" href="<?= asset('fontawesome/css/all.min.css') ?>">
  <script defer src="<?= asset('js/app.js') ?>"></script>
</head>
<body class="bg-white text-slate-700">
  <?php partial('public_header', ['active' => $active ?? '']); ?>
  <main>
    <?php partial('flash'); ?>
    <?= $content ?>
  </main>
  <?php partial('public_footer'); ?>
</body>
</html>
