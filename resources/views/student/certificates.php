<?php /** @var array $rows */ ?>
<div class="mb-7"><h2 class="text-2xl font-bold">My Certificates</h2><p class="mt-1 text-sm text-slate-500">Download your earned certificates and share the verification code.</p></div>
<?php if (!$rows): ?>
  <div class="card p-14 text-center"><?= icon('award', 'mx-auto h-12 w-12 text-slate-300') ?><h3 class="mt-4 text-lg font-bold">No certificates yet</h3><p class="mt-2 text-sm text-slate-500">Complete a course and pass its assessment to earn one.</p></div>
<?php else: ?>
  <div class="grid gap-5 md:grid-cols-2 xl:grid-cols-3">
    <?php foreach ($rows as $cert): ?>
      <article class="card overflow-hidden">
        <div class="bg-gradient-to-br from-brand-800 to-brand-950 p-6 text-white">
          <div class="flex items-start justify-between">
            <span class="grid h-11 w-11 place-items-center rounded-xl bg-gold-400 text-slate-900"><?= icon('award', 'h-5 w-5') ?></span>
            <?= status_badge($cert['status']) ?>
          </div>
          <p class="mt-5 text-xs uppercase tracking-widest text-brand-200">Certificate of Completion</p>
          <h3 class="mt-1 text-lg font-bold leading-snug"><?= e($cert['course_title']) ?></h3>
        </div>
        <div class="p-5">
          <dl class="space-y-2 text-xs">
            <div class="flex justify-between"><dt class="text-slate-400">Number</dt><dd class="font-mono font-semibold"><?= e($cert['certificate_number']) ?></dd></div>
            <div class="flex justify-between"><dt class="text-slate-400">Verify code</dt><dd class="font-mono font-semibold"><?= e($cert['verification_code']) ?></dd></div>
            <div class="flex justify-between"><dt class="text-slate-400">Issued</dt><dd><?= e(date_fmt($cert['issued_at'])) ?></dd></div>
          </dl>
          <div class="mt-5 flex gap-2">
            <a href="<?= e(route('student/certificate-preview&id=' . (int) $cert['id'])) ?>" class="btn-outline btn-sm flex-1"><?= icon('eye', 'h-4 w-4') ?> Preview</a>
            <?php if ($cert['status'] === 'active'): ?>
              <a href="<?= route('student/download-certificate&id=' . $cert['id']) ?>" class="btn-primary btn-sm flex-1"><?= icon('download', 'h-4 w-4') ?> Download PDF</a>
            <?php endif; ?>
            <a href="<?= route('verify-certificate') ?>" class="btn-outline btn-sm">Verify</a>
          </div>
        </div>
      </article>
    <?php endforeach; ?>
  </div>
  <?php partial('pagination', ['pagination' => $pagination, 'label' => 'certificates']); ?>
<?php endif; ?>
