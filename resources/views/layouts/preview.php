<?php $app = config('app'); ?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title><?= e(($title ?? 'Preview') . ' | ' . $app['name']) ?></title>
  <link rel="icon" type="image/png" href="<?= asset('images/favicon.png') ?>">
  <link rel="stylesheet" href="<?= asset('css/app.css') ?>">
  <style>
    @media print {
      @page { size: A4 landscape; margin: 12mm; }
      body { background: #fff !important; -webkit-print-color-adjust: exact; print-color-adjust: exact; }
      .no-print { display: none !important; }
      .print-sheet { max-width: none !important; margin: 0 !important; padding: 0 !important; box-shadow: none !important; border: 0 !important; }
      tr { break-inside: avoid; }
    }
  </style>
</head>
<body class="bg-slate-100 text-slate-700">
  <div class="mx-auto max-w-6xl px-4 py-6">
    <?= $content ?>
  </div>
</body>
</html>
