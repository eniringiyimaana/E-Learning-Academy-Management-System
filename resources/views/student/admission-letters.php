<?php /** @var array $rows $pagination $filterFields */ ?>
<div class="mb-7 flex flex-wrap items-start justify-between gap-4">
  <div>
    <h2 class="text-2xl font-bold">My Admission Letters</h2>
    <p class="mt-1 text-sm text-slate-500">Generated immediately after enrollment — payment verification is not required.</p>
  </div>
  <a class="btn-outline" href="<?= route('student/dashboard') ?>"><?= icon('arrow-left', 'h-4 w-4') ?> Dashboard</a>
</div>

<div class="mb-5 rounded-2xl border border-brand-100 bg-brand-50/70 p-4 text-sm text-brand-900">
  <?= icon('info', 'h-4 w-4 mr-2 inline') ?>
  Your admission letter confirms your reserved place. For paid programmes the letter is marked provisional until your payment reference is verified.
</div>

<?php partial('table_filters', ['fields' => $filterFields]); ?>

<div class="table-wrap">
  <table class="table-academy">
    <thead><tr><th>Letter</th><th>Programme</th><th>Issued</th><th>Payment</th><th class="text-right">Actions</th></tr></thead>
    <tbody>
      <?php if (!$rows): ?>
        <tr><td colspan="5" class="p-10 text-center text-slate-500">No admission letters yet. Enroll in a course to have one generated automatically.</td></tr>
      <?php endif; ?>
      <?php foreach ($rows as $row): ?>
        <?php
          $payment = (string) $row['payment_status'];
          $badge = $payment === 'verified' || $payment === 'not_required'
              ? 'bg-emerald-50 text-emerald-700'
              : 'bg-amber-50 text-amber-700';
        ?>
        <tr>
          <td>
            <p class="font-mono text-xs font-semibold text-slate-800"><?= e($row['letter_number']) ?></p>
            <p class="mt-0.5 text-xs text-slate-400"><?= e($row['verification_code']) ?></p>
          </td>
          <td>
            <p class="font-semibold"><?= e($row['course_title']) ?></p>
            <p class="mt-0.5 text-xs text-slate-400">Code: <?= e($row['course_code']) ?></p>
          </td>
          <td class="text-xs text-slate-500"><?= e(date_fmt($row['issued_at'])) ?></td>
          <td><span class="chip <?= $badge ?>"><?= e(str_replace('_', ' ', ucfirst($payment))) ?></span></td>
          <td class="text-right">
            <div class="flex justify-end gap-2">
              <a class="btn-outline btn-sm" href="<?= route('student/admission-letter&id=' . (int) $row['id']) ?>"><?= icon('eye', 'h-4 w-4') ?> Preview</a>
              <a class="btn-primary btn-sm" href="<?= route('student/download-admission-letter&id=' . (int) $row['id']) ?>"><?= icon('download', 'h-4 w-4') ?> PDF</a>
            </div>
          </td>
        </tr>
      <?php endforeach; ?>
    </tbody>
  </table>
</div>
<?php partial('pagination', ['pagination' => $pagination, 'label' => 'admission letters']); ?>
