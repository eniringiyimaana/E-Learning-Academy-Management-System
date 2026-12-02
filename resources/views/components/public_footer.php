<?php $app = config('app'); ?>
<footer class="bg-slate-900 text-slate-300">
  <div class="container-academy grid gap-10 py-14 md:grid-cols-2 lg:grid-cols-4">
    <div>
      <div class="flex items-center gap-2.5 text-white">
        <span class="grid h-10 w-10 shrink-0 place-items-center rounded-xl bg-white"><img class="h-9 w-9 object-contain" src="<?= asset('images/logo.png') ?>" alt="YCBN logo"></span>
        <span class="text-base font-bold">Youth Capacity Building Network</span>
      </div>
      <p class="mt-4 text-sm leading-6 text-slate-400"><?= e(setting('about_text', $app['tagline'])) ?></p>
      <div class="mt-5 space-y-2 text-sm text-slate-400">
        <p class="flex items-start gap-2"><?= icon('pin', 'mt-0.5 h-4 w-4 shrink-0 text-brand-400') ?> <?= e(setting('site_address', $app['address'])) ?></p>
        <p class="flex items-center gap-2"><?= icon('phone', 'h-4 w-4 shrink-0 text-brand-400') ?> <?= e(setting('site_phone', $app['phone'])) ?></p>
        <p class="flex items-center gap-2"><?= icon('mail', 'h-4 w-4 shrink-0 text-brand-400') ?> <?= e(setting('site_email', $app['email'])) ?></p>
      </div>
    </div>

    <div>
      <h3 class="text-sm font-semibold uppercase tracking-wider text-white">Explore</h3>
      <ul class="mt-5 space-y-3 text-sm">
        <li><a class="hover:text-white" href="<?= route('about') ?>">About YCBN</a></li>
        <li><a class="hover:text-white" href="<?= route('programmes') ?>">The Academy</a></li>
        <li><a class="hover:text-white" href="<?= route('courses') ?>">Learning Areas</a></li>
        <li><a class="hover:text-white" href="<?= route('instructors') ?>">Meet the Facilitators</a></li>
        <li><a class="hover:text-white" href="<?= route('alumni') ?>">Alumni network</a></li>
        <li><a class="hover:text-white" href="<?= route('admissions') ?>">How to Register</a></li>
      </ul>
    </div>

    <div>
      <h3 class="text-sm font-semibold uppercase tracking-wider text-white">Learning Areas</h3>
      <ul class="mt-5 space-y-3 text-sm">
        <?php foreach (learning_areas(6) as $area): ?>
          <li><a class="hover:text-white" href="<?= route('courses') ?>"><?= e($area['name']) ?></a></li>
        <?php endforeach; ?>
        <li><a class="font-semibold text-brand-400 hover:text-white" href="<?= route('courses') ?>">All nine areas <?= icon('arrow-right', 'inline h-4 w-4') ?></a></li>
      </ul>
    </div>

    <div>
      <h3 class="text-sm font-semibold uppercase tracking-wider text-white">Stay Connected</h3>
      <p class="mt-5 text-sm text-slate-400">Get Academy news, session reminders and learning tips.</p>
      <a href="<?= route('contact') ?>" class="btn-gold btn-sm mt-4"><?= icon('send', 'h-4 w-4') ?> Contact us</a>
      <div class="mt-6 flex gap-3">
        <a href="<?= e(setting('facebook_url', '#')) ?>" class="grid h-9 w-9 place-items-center rounded-lg bg-white/10 hover:bg-brand-600" aria-label="Facebook"><i class="fa-brands fa-facebook-f"></i></a>
        <a href="<?= e(setting('instagram_url', '#')) ?>" class="grid h-9 w-9 place-items-center rounded-lg bg-white/10 hover:bg-brand-600" aria-label="Instagram"><i class="fa-brands fa-instagram"></i></a>
        <a href="<?= e(setting('linkedin_url', '#')) ?>" class="grid h-9 w-9 place-items-center rounded-lg bg-white/10 hover:bg-brand-600" aria-label="LinkedIn"><i class="fa-brands fa-linkedin-in"></i></a>
      </div>
    </div>
  </div>
  <div class="border-t border-white/10">
    <div class="container-academy flex flex-col gap-2 py-5 text-xs text-slate-500 sm:flex-row sm:items-center sm:justify-between">
      <p>&copy; <?= date('Y') ?> <?= e($app['org']) ?>. Youth-led development organisation in Uganda.</p>
      <p><a class="hover:text-white" href="<?= route('faq') ?>">FAQ</a> &nbsp;·&nbsp; <a class="hover:text-white" href="<?= route('verify-certificate') ?>">Verify a certificate</a> &nbsp;·&nbsp; <a class="hover:text-white" href="<?= route('privacy') ?>">Privacy</a> &nbsp;·&nbsp; <a class="hover:text-white" href="<?= route('terms') ?>">Terms</a></p>
    </div>
  </div>
</footer>
