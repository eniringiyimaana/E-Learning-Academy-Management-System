<?php /** @var array $rows $columns */ ?>
<div class="no-print mb-6 flex flex-wrap items-center justify-between gap-3">
  <div>
    <h2 class="text-2xl font-bold">Online preview</h2>
    <p class="mt-1 text-sm text-slate-500">Review the report in your browser, then print or save it as a PDF.</p>
  </div>
  <div class="flex flex-wrap gap-2">
    <a class="btn-outline" href="<?= e(url('index.php?' . $backQuery)) ?>"><?= icon('arrow-left', 'h-4 w-4') ?> Back to reports</a>
    <button class="btn-primary" type="button" data-print><?= icon('print', 'h-4 w-4') ?> Print / Save as PDF</button>
    <a class="btn-outline" href="<?= e(url('index.php?' . $downloadQuery . '&format=csv')) ?>"><?= icon('download', 'h-4 w-4') ?> CSV</a>
    <a class="btn-outline" href="<?= e(url('index.php?' . $downloadQuery . '&format=pdf')) ?>"><?= icon('download', 'h-4 w-4') ?> PDF</a>
  </div>
</div>

<div class="card print-sheet p-8">
  <header class="border-b-2 border-brand-600 pb-5">
    <div class="flex flex-wrap items-start justify-between gap-4">
      <div class="flex items-start gap-4">
        <img class="h-14 w-14 shrink-0 object-contain" src="<?= asset('images/logo.png') ?>" alt="<?= e(config('app.name')) ?> logo">
        <div>
          <p class="text-xs font-bold uppercase tracking-widest text-brand-600"><?= e(config('app.name')) ?></p>
          <h1 class="mt-2 font-serif text-3xl font-bold text-slate-900"><?= e($typeLabel) ?> report</h1>
          <p class="mt-1 text-sm text-slate-500">Period: <?= e(date_fmt($from)) ?> — <?= e(date_fmt($to)) ?></p>
        </div>
      </div>
      <div class="text-right text-xs text-slate-500">
        <p>Generated <?= e(date('d M Y, H:i')) ?></p>
        <p class="mt-1"><?= (int) $total ?> record(s)</p>
      </div>
    </div>
    <?php if ($search !== '' || $status !== '' || $courseId > 0): ?>
      <p class="mt-4 text-xs text-slate-500">
        Filters:
        <?php if ($search !== ''): ?> search “<?= e($search) ?>” <?php endif; ?>
        <?php if ($status !== ''): ?> · status <?= e($status) ?> <?php endif; ?>
        <?php if ($courseId > 0): ?> · course #<?= (int) $courseId ?> <?php endif; ?>
      </p>
    <?php endif; ?>
  </header>

  <?php if ($truncated): ?>
    <p class="alert alert-warning mt-5 block">Showing the first 500 of <?= (int) $total ?> rows. Download the CSV for the complete dataset.</p>
  <?php endif; ?>

  <div class="table-wrap mt-6">
    <table class="table-academy">
      <thead><tr><?php foreach ($columns as $label): ?><th><?= e($label) ?></th><?php endforeach; ?></tr></thead>
      <tbody>
        <?php if (!$rows): ?>
          <tr><td colspan="<?= count($columns) ?>" class="p-10 text-center text-slate-500">No records match the selected filters.</td></tr>
        <?php else: ?>
          <?php foreach ($rows as $row): ?>
            <tr>
              <?php foreach ($columns as $key => $label): ?>
                <?php $value = $row[$key] ?? ''; ?>
                <td>
                  <?php if ($key === 'status' || $key === 'payment_status'): ?><?= status_badge((string) ($value ?: 'unknown')) ?>
                  <?php elseif ($key === 'amount'): ?><?= e(money($value)) ?>
                  <?php elseif (str_contains((string) $key, 'date') || str_ends_with((string) $key, '_at')): ?><?= e(date_fmt($value ?: null)) ?>
                  <?php else: ?><?= e(truncate((string) ($value === '' || $value === null ? '—' : $value), 70)) ?><?php endif; ?>
                </td>
              <?php endforeach; ?>
            </tr>
          <?php endforeach; ?>
        <?php endif; ?>
      </tbody>
    </table>
  </div>

  <footer class="mt-10 border-t border-slate-200 pt-4 text-center text-[11px] text-slate-400">
    <?= e(config('app.name')) ?> · <?= e(config('app.tagline')) ?>
  </footer>
</div>

<script>document.querySelector('[data-print]')?.addEventListener('click', function () { window.print(); });</script>
