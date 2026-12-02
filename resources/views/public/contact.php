<?php $errors = errors(); ?>
<section class="bg-gradient-to-br from-brand-700 via-brand-700 to-teal-600 py-20 text-white">
  <div class="container-academy">
    <p class="eyebrow text-gold-300">Get in Touch</p>
    <h1 class="mt-3 font-serif text-4xl font-bold text-white sm:text-5xl">Contact Us</h1>
    <p class="mt-5 max-w-2xl text-lg text-slate-200">Questions about the Academy, registration, payments or sponsoring participants? Send us a message.</p>
  </div>
</section>

<section class="section-pad bg-white">
  <div class="container-academy grid gap-12 lg:grid-cols-[1fr_380px]">
    <div class="card p-7 sm:p-9">
      <h2 class="text-2xl font-bold">Send an enquiry</h2>
      <p class="mt-2 text-sm text-slate-500">We usually respond within one business day.</p>
      <form method="post" class="mt-7 space-y-5">
        <?= csrf_field() ?>
        <div class="grid gap-5 sm:grid-cols-2">
          <div>
            <label class="form-label" for="name">Full name *</label>
            <input class="form-input" id="name" name="name" value="<?= old('name') ?>" required>
            <?php if (isset($errors['name'])): ?><p class="form-error"><?= e($errors['name']) ?></p><?php endif; ?>
          </div>
          <div>
            <label class="form-label" for="email">Email address *</label>
            <input class="form-input" type="email" id="email" name="email" value="<?= old('email') ?>" required>
            <?php if (isset($errors['email'])): ?><p class="form-error"><?= e($errors['email']) ?></p><?php endif; ?>
          </div>
        </div>
        <div class="grid gap-5 sm:grid-cols-2">
          <div>
            <label class="form-label" for="phone">Phone number</label>
            <input class="form-input" id="phone" name="phone" value="<?= old('phone') ?>">
          </div>
          <div>
            <label class="form-label" for="subject">Subject *</label>
            <input class="form-input" id="subject" name="subject" value="<?= old('subject') ?>" required>
            <?php if (isset($errors['subject'])): ?><p class="form-error"><?= e($errors['subject']) ?></p><?php endif; ?>
          </div>
        </div>
        <div>
          <label class="form-label" for="message">Your message *</label>
          <textarea class="form-textarea" id="message" name="message" rows="6" required><?= old('message') ?></textarea>
          <?php if (isset($errors['message'])): ?><p class="form-error"><?= e($errors['message']) ?></p><?php endif; ?>
        </div>
        <button class="btn-primary" type="submit"><?= icon('send', 'h-4 w-4') ?> Send message</button>
      </form>
    </div>

    <aside class="space-y-6">
      <div class="card p-7">
        <h2 class="text-lg font-bold">Talk to the Academy team</h2>
        <div class="mt-5 space-y-4 text-sm text-slate-600">
          <p class="flex gap-3"><?= icon('pin', 'mt-0.5 h-5 w-5 shrink-0 text-brand-600') ?> <span><?= e(setting('site_address', config('app.address'))) ?></span></p>
          <p class="flex gap-3"><?= icon('phone', 'mt-0.5 h-5 w-5 shrink-0 text-brand-600') ?> <span><a href="tel:+256756173796" class="hover:text-brand-700">0756173796</a> / <a href="tel:+256760315494" class="hover:text-brand-700">0760315494</a></span></p>
          <p class="flex gap-3"><?= icon('mail', 'mt-0.5 h-5 w-5 shrink-0 text-brand-600') ?> <a href="mailto:<?= e(setting('site_email', '')) ?>" class="hover:text-brand-700"><?= e(setting('site_email', config('app.email'))) ?></a></p>
          <p class="flex gap-3"><?= icon('clock', 'mt-0.5 h-5 w-5 shrink-0 text-brand-600') ?> <span>Live online sessions · current intake 13 Dec 2026 – 31 Jan 2027</span></p>
        </div>
        <a href="https://wa.me/256760315494" target="_blank" rel="noopener" class="btn-primary btn-block mt-6">Message us on WhatsApp</a>
      </div>
      <div class="rounded-2xl bg-brand-800 p-7 text-white">
        <h3 class="text-lg font-bold">Already a student?</h3>
        <p class="mt-2 text-sm text-slate-300">Sign in to access your courses, assignments and results.</p>
        <a href="<?= route('login') ?>" class="btn-gold btn-block mt-5">Student login</a>
      </div>
      <div class="card p-7">
        <h3 class="text-lg font-bold">Verify a certificate</h3>
        <p class="mt-2 text-sm text-slate-500">Employers and institutions can confirm the authenticity of a YCBN Academy certificate.</p>
        <a href="<?= route('verify-certificate') ?>" class="btn-outline btn-block mt-5">Open verification page</a>
      </div>
    </aside>
  </div>
</section>
