<?php $messages = flash_messages(); ?>
<?php if ($messages): ?>
<div class="fixed right-4 top-4 z-[100] w-[min(24rem,calc(100vw-2rem))] space-y-2" id="flash-stack">
  <?php foreach ($messages as $m): ?>
    <?php
      $styles = [
        'success' => 'alert-success border-emerald-200',
        'error'   => 'alert-error border-rose-200',
        'warning' => 'alert-warning border-amber-200',
        'info'    => 'alert-info border-sky-200',
      ];
      $icons = ['success' => 'check-circle', 'error' => 'warning', 'warning' => 'warning', 'info' => 'info'];
    ?>
    <div class="alert shadow-soft <?= $styles[$m['type']] ?? $styles['info'] ?>" role="alert">
      <?= icon($icons[$m['type']] ?? 'info', 'mt-0.5 h-5 w-5 shrink-0') ?>
      <span class="flex-1"><?= e($m['message']) ?></span>
      <button type="button" class="opacity-60 hover:opacity-100" data-dismiss-flash aria-label="Dismiss"><?= icon('x', 'h-4 w-4') ?></button>
    </div>
  <?php endforeach; ?>
</div>
<?php endif; ?>
