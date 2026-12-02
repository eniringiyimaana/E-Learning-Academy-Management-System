<?php /** @var array $cert */ ?>
<div class="no-print mb-6 flex flex-wrap items-center justify-between gap-3">
  <div>
    <h2 class="text-2xl font-bold">Certificate preview</h2>
    <p class="mt-1 text-sm text-slate-500">Print it or save it as a PDF from your browser.</p>
  </div>
  <div class="flex flex-wrap gap-2">
    <a class="btn-outline" href="<?= e(route('student/certificates')) ?>"><?= icon('arrow-left', 'h-4 w-4') ?> My certificates</a>
    <button class="btn-primary" type="button" data-print><?= icon('print', 'h-4 w-4') ?> Print / Save as PDF</button>
    <?php if ($cert['status'] === 'active'): ?>
      <a class="btn-outline" href="<?= e(route('student/download-certificate&id=' . (int) $cert['id'])) ?>"><?= icon('download', 'h-4 w-4') ?> Download PDF</a>
    <?php endif; ?>
  </div>
</div>

<div class="print-sheet relative mx-auto bg-white p-10 sm:p-14" style="max-width: 1000px; border: 3px solid #0284c7; outline: 1px solid #0d9488; outline-offset: -10px;">
  <div class="text-center">
    <p class="text-xs font-bold uppercase tracking-[0.3em] text-brand-600"><?= e(config('app.name')) ?></p>
    <h1 class="mt-3 font-serif text-3xl font-bold tracking-wide text-slate-900 sm:text-4xl">Certificate of Completion</h1>
    <div class="mx-auto mt-4 h-0.5 w-40 bg-gold-400"></div>
  </div>

  <p class="mt-12 text-center text-sm text-slate-500">This is proudly presented to</p>
  <h2 class="mt-3 text-center font-serif text-4xl font-bold text-slate-900"><?= e($cert['student_name']) ?></h2>
  <div class="mx-auto mt-3 h-px w-80 max-w-full bg-slate-300"></div>

  <p class="mt-8 text-center text-sm text-slate-500">for successfully completing the programme</p>
  <h3 class="mt-3 text-center text-2xl font-bold text-brand-700"><?= e($cert['course_title']) ?></h3>
  <p class="mt-2 text-center text-xs uppercase tracking-widest text-slate-400">Course code: <?= e($cert['course_code']) ?></p>

  <div class="mt-14 grid gap-8 sm:grid-cols-2">
    <div class="text-sm">
      <p class="text-slate-500">Completion date: <span class="font-semibold text-slate-800"><?= e(date_fmt($cert['completion_date'])) ?></span></p>
      <p class="mt-2 text-slate-500">Issued: <span class="font-semibold text-slate-800"><?= e(date_fmt($cert['issued_at'])) ?></span></p>
      <p class="mt-2 font-mono text-xs text-slate-500">No: <?= e($cert['certificate_number']) ?></p>
    </div>
    <div class="text-center sm:text-right">
      <div class="mx-auto h-px w-56 bg-slate-300 sm:ml-auto sm:mr-0"></div>
      <p class="mt-2 font-serif text-lg font-bold text-slate-800"><?= e($cert['signatory'] ?: setting('certificate_signatory', config('app.name'))) ?></p>
      <p class="text-xs uppercase tracking-wider text-slate-400">Authorised Signatory</p>
    </div>
  </div>

  <div class="mt-12 border-t border-slate-200 pt-4 text-center text-xs text-slate-500">
    <p>Verify at <?= e(setting('site_name', config('app.name'))) ?> · Code <span class="font-mono font-semibold text-slate-700"><?= e($cert['verification_code']) ?></span></p>
    <a class="text-brand-700 underline no-print" href="<?= e(route('verify-certificate', ['code' => $cert['verification_code']])) ?>">Verify this certificate online</a>
    <?php if ($cert['status'] !== 'active'): ?><p class="mt-2 font-bold text-rose-600">STATUS: REVOKED</p><?php else: ?><p class="mt-2 text-slate-400">Authentic when verified with the code above</p><?php endif; ?>
  </div>
</div>

<script>document.querySelector('[data-print]')?.addEventListener('click', function () { window.print(); });</script>
