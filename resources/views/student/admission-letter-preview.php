<?php /** @var array $letter */ ?>
<div class="no-print mb-6 flex flex-wrap items-center justify-between gap-3">
  <div>
    <h2 class="text-2xl font-bold">Admission letter preview</h2>
    <p class="mt-1 text-sm text-slate-500">Print it or save it as a PDF from your browser.</p>
  </div>
  <div class="flex flex-wrap gap-2">
    <a class="btn-outline" href="<?= e(route('student/admission-letters')) ?>"><?= icon('arrow-left', 'h-4 w-4') ?> My admission letters</a>
    <button class="btn-primary" type="button" data-print><?= icon('print', 'h-4 w-4') ?> Print / Save as PDF</button>
    <?php if ($letter['status'] === 'issued'): ?>
      <a class="btn-outline" href="<?= e(route('student/download-admission-letter&id=' . (int) $letter['id'])) ?>"><?= icon('download', 'h-4 w-4') ?> Download PDF</a>
    <?php endif; ?>
  </div>
</div>

<div class="print-sheet relative mx-auto bg-white p-10 sm:p-14" style="max-width: 820px; border: 2px solid #1d4eb6;">
  <div class="flex items-start justify-between gap-5 border-b border-slate-200 pb-6">
    <div class="flex items-start gap-4">
      <img class="h-14 w-14 shrink-0 object-contain" src="<?= asset('images/logo.png') ?>" alt="YCBN logo">
      <div>
        <p class="text-sm font-bold uppercase tracking-widest text-brand-700"><?= e(config('app.name')) ?></p>
        <p class="mt-1 text-xs text-slate-500"><?= e(config('app.tagline')) ?></p>
        <p class="mt-1 text-[11px] text-slate-400"><?= e(config('app.address')) ?> · <?= e(config('app.phone')) ?></p>
      </div>
    </div>
    <div class="text-right text-[11px] text-slate-500">
      <p class="font-mono font-semibold text-slate-700"><?= e($letter['letter_number']) ?></p>
      <p class="mt-1">Issued <?= e(date_fmt($letter['issued_at'])) ?></p>
    </div>
  </div>

  <h1 class="mt-10 text-center text-2xl font-bold tracking-[0.18em] text-brand-700">ADMISSION LETTER</h1>
  <div class="mx-auto mt-4 h-0.5 w-40 bg-gold-400"></div>

  <div class="mt-10 text-sm">
    <p class="text-xs font-bold uppercase tracking-widest text-brand-600">To</p>
    <p class="mt-2 text-lg font-bold text-slate-900"><?= e($letter['student_name']) ?></p>
    <p class="mt-1 text-xs text-slate-500">Student ID: <?= e($letter['student_id'] ?: '—') ?></p>
    <p class="mt-1 text-xs text-slate-500">Email: <?= e($letter['email']) ?></p>
    <?php if (!empty($letter['address'])): ?><p class="mt-1 text-xs text-slate-500"><?= e($letter['address']) ?></p><?php endif; ?>
    <?php if (trim((string) ($letter['city'] ?? '')) !== ''): ?><p class="mt-1 text-xs text-slate-500"><?= e(trim($letter['city'] . ($letter['country'] ? ', ' . $letter['country'] : ''))) ?></p><?php endif; ?>
  </div>

  <div class="mt-8 space-y-4 text-sm leading-relaxed text-slate-700">
    <p>Dear <?= e(explode(' ', (string) $letter['student_name'])[0]) ?>,</p>
    <p>We are pleased to confirm your admission to <strong><?= e($letter['course_title']) ?></strong> (<?= e($letter['course_code']) ?>). Your place has been reserved following your enrollment request.</p>
    <p>This letter is issued immediately after enrollment, before payment verification. Your admission remains provisional until the required payment is verified, but no payment is needed for this letter to be valid.</p>
  </div>

  <div class="mt-9 rounded-xl border border-slate-200 bg-slate-50 p-5 text-sm">
    <p class="text-xs font-bold uppercase tracking-widest text-brand-700">Programme details</p>
    <div class="mt-4 grid gap-3 sm:grid-cols-2">
      <p><span class="text-slate-500">Programme:</span> <span class="font-semibold"><?= e($letter['course_title']) ?></span></p>
      <p><span class="text-slate-500">Course code:</span> <span class="font-semibold"><?= e($letter['course_code']) ?></span></p>
      <p><span class="text-slate-500">Level:</span> <span class="font-semibold"><?= e(ucwords(str_replace('_', ' ', (string) $letter['level']))) ?></span></p>
      <p><span class="text-slate-500">Duration:</span> <span class="font-semibold"><?= (int) $letter['duration_hours'] ?> hours</span></p>
      <p><span class="text-slate-500">Enrolled:</span> <span class="font-semibold"><?= e(date_fmt($letter['enrolled_at'])) ?></span></p>
      <p><span class="text-slate-500">Programme lead:</span> <span class="font-semibold"><?= e($letter['instructor_name'] ?: 'Academy faculty') ?></span></p>
    </div>
    <?php
      $confirmed = in_array($letter['payment_status'], ['verified', 'not_required'], true);
    ?>
    <p class="mt-4 border-t border-slate-200 pt-4 text-xs font-semibold <?= $confirmed ? 'text-emerald-700' : 'text-amber-700' ?>">
      Admission status: <?= $confirmed ? 'Confirmed' : 'Provisional - payment pending verification' ?>
    </p>
  </div>

  <div class="mt-8 text-sm leading-relaxed text-slate-600">
    <p class="text-xs font-bold uppercase tracking-widest text-brand-700">Next steps</p>
    <p class="mt-2">Submit your payment reference in the student portal if you have not already done so. Keep this letter for your records and present it when reporting to the Academy.</p>
  </div>

  <div class="mt-12 flex items-end justify-between gap-6">
    <p class="max-w-md text-[11px] text-slate-400">This document confirms admission to the named programme and is issued automatically by the Academy management system.</p>
    <div class="w-64 text-center">
      <div class="h-px bg-slate-300"></div>
      <p class="mt-2 font-serif text-base font-bold text-slate-800"><?= e(setting('certificate_signatory', config('app.name'))) ?></p>
      <p class="text-[11px] uppercase tracking-wider text-slate-400">Authorised Admissions Officer</p>
    </div>
  </div>

  <div class="mt-10 border-t border-slate-200 pt-4 text-center text-[11px] text-slate-500">
    <p><?= e(config('app.name')) ?> · Verification code <span class="font-mono font-semibold text-slate-700"><?= e($letter['verification_code']) ?></span></p>
  </div>
</div>

<script>document.querySelector('[data-print]')?.addEventListener('click', function () { window.print(); });</script>
