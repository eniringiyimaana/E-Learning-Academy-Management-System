<?php $app = config('app'); ?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title><?= e(($title ?? 'Error') . ' | ' . $app['name']) ?></title>
  <link rel="stylesheet" href="<?= asset('css/app.css') ?>">
  <link rel="stylesheet" href="<?= asset('fontawesome/css/all.min.css') ?>">
</head>
<body class="grid min-h-screen place-items-center bg-slate-50 p-6">
  <div class="w-full max-w-lg text-center">
    <a href="<?= route('home') ?>" class="inline-flex items-center gap-2 text-xl font-bold text-brand-700">
      <span class="grid h-10 w-10 place-items-center rounded-xl bg-brand-600 text-white"><i class="fa-solid fa-graduation-cap"></i></span>
      <?= e($app['name']) ?>
    </a>
    <div class="card mt-8 p-10">
      <?= $content ?>
      <a href="<?= route('home') ?>" class="btn-primary mt-6"><?= icon('arrow-left', 'w-4 h-4') ?> Back to homepage</a>
    </div>
  </div>
</body>
</html>
