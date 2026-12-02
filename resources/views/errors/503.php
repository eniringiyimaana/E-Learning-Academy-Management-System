<div class="text-6xl text-brand-600"><?= icon('warning', 'h-16 w-16 mx-auto') ?></div>
<h1 class="mt-6 text-2xl font-bold"><?= e($title ?? '503 — Temporarily unavailable') ?></h1>
<p class="mt-3 text-sm text-slate-500"><?= e($message ?? 'The academy is temporarily unavailable. Please try again shortly.') ?></p>

<?php if (!empty($technical)): ?>
  <div class="mt-6 rounded-lg border border-amber-200 bg-amber-50 p-4 text-left">
    <p class="text-xs font-semibold uppercase tracking-wide text-amber-700"><?= e($technical) ?></p>
    <p class="mt-2 break-words font-mono text-xs leading-5 text-amber-900"><?= e($message) ?></p>
  </div>
<?php endif; ?>
