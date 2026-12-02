<?php $app = config('app'); ?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title><?= e(($title ?? 'Dashboard') . ' | ' . $app['name']) ?></title>
  <link rel="icon" type="image/png" href="<?= asset('images/favicon.png') ?>">
  <link rel="stylesheet" href="<?= asset('css/app.css') ?>">
  <link rel="stylesheet" href="<?= asset('fontawesome/css/all.min.css') ?>">
  <script defer src="<?= asset('js/app.js') ?>"></script>
  <?php foreach (($scripts ?? []) as $script): ?>
    <script defer src="<?= asset($script) ?>"></script>
  <?php endforeach; ?>
</head>
<body class="bg-slate-50 text-slate-700">
  <?php partial('sidebar', ['role' => auth()->role(), 'active' => $active ?? '']); ?>

  <div class="min-h-screen lg:pl-72">
    <?php partial('topbar', ['title' => $title ?? 'Dashboard']); ?>
    <main class="px-4 py-6 sm:px-6 lg:px-8 lg:py-8">
      <?php partial('flash'); ?>
      <?= $content ?>
    </main>
    <footer class="border-t border-slate-200 px-6 py-5 text-center text-xs text-slate-400">
      &copy; <?= date('Y') ?> <?= e($app['name']) ?>. All rights reserved.
    </footer>
  </div>
</body>
</html>
