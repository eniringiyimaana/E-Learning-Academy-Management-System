<?php /** @var string $code, array|null $result */ ?>
<section class="bg-gradient-to-br from-brand-700 via-brand-700 to-teal-600 py-20 text-white">
  <div class="container-academy">
    <p class="eyebrow text-gold-300">Authenticity Check</p>
    <h1 class="mt-3 font-serif text-4xl font-bold text-white sm:text-5xl">Verify a Certificate</h1>
    <p class="mt-5 max-w-2xl text-lg text-slate-200">Enter the certificate number or verification code printed on the document.</p>
  </div>
</section>

<section class="section-pad bg-white">
  <div class="container-academy max-w-3xl">
    <form method="get" action="<?= url('index.php') ?>" class="card flex flex-col gap-3 p-6 sm:flex-row">
      <input type="hidden" name="r" value="verify-certificate">
      <div class="relative flex-1">
        <?= icon('shield', 'absolute left-3 top-1/2 h-5 w-5 -translate-y-1/2 text-slate-400') ?>
        <input class="form-input pl-10" name="code" value="<?= e($code) ?>" placeholder="e.g. YCBN-CERT-2026-0001" required>
      </div>
      <button class="btn-primary" type="submit"><?= icon('search', 'h-4 w-4') ?> Verify</button>
    </form>

    <?php if ($code !== ''): ?>
      <?php if ($result): ?>
        <div class="card mt-8 p-8">
          <div class="alert <?= $result['status'] === 'active' ? 'alert-success' : 'alert-error' ?>">
            <?= icon($result['status'] === 'active' ? 'check-circle' : 'warning', 'h-6 w-6 shrink-0') ?>
            <div>
              <p class="font-bold"><?= $result['status'] === 'active' ? 'This certificate is authentic and active.' : 'This certificate has been revoked.' ?></p>
              <p class="mt-1 text-xs">Every check is recorded for audit purposes.</p>
            </div>
          </div>
          <dl class="mt-7 grid gap-5 sm:grid-cols-2">
            <?php foreach ([
              'Certificate number' => $result['certificate_number'],
              'Verification code' => $result['verification_code'],
              'Awarded to' => $result['student_name'],
              'Course' => $result['course_title'],
              'Completion date' => date_fmt($result['completion_date']),
              'Issued on' => date_fmt($result['issued_at']),
              'Issued by' => $result['issued_by_name'] ?: config('app.name'),
              'Status' => ucfirst($result['status']),
            ] as $label => $value): ?>
              <div class="rounded-xl bg-slate-50 p-4">
                <dt class="text-xs font-medium uppercase tracking-wider text-slate-400"><?= e($label) ?></dt>
                <dd class="mt-1 font-semibold text-slate-900"><?= e($value) ?></dd>
              </div>
            <?php endforeach; ?>
          </dl>
        </div>
      <?php else: ?>
        <div class="alert alert-error mt-8">
          <?= icon('warning', 'h-6 w-6 shrink-0') ?>
          <div><p class="font-bold">No certificate found</p><p class="mt-1">Check the number or code and try again.</p></div>
        </div>
      <?php endif; ?>
    <?php endif; ?>
  </div>
</section>
