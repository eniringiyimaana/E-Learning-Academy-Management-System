<section class="bg-gradient-to-br from-brand-700 via-brand-700 to-teal-600 py-20 text-white">
  <div class="container-academy">
    <p class="eyebrow text-gold-300">Help Centre</p>
    <h1 class="mt-3 font-serif text-4xl font-bold text-white sm:text-5xl">Frequently Asked Questions</h1>
    <p class="mt-5 text-lg text-slate-200">Everything you need to know about the Academy's holiday programme, 13 December 2026 – 31 January 2027.</p>
  </div>
</section>

<section class="section-pad bg-white">
  <div class="container-academy mx-auto max-w-4xl">
    <div class="space-y-4">
      <?php foreach ($faqs as $index => $faq): ?>
        <details class="card group p-6" <?= $index === 0 ? 'open' : '' ?>>
          <summary class="flex cursor-pointer list-none items-center justify-between gap-4 font-semibold text-slate-900">
            <span><?= e($faq['q']) ?></span>
            <span class="grid h-7 w-7 shrink-0 place-items-center rounded-lg bg-brand-50 text-brand-600 transition group-open:rotate-180"><?= icon('chevron-down', 'h-4 w-4') ?></span>
          </summary>
          <p class="mt-4 text-sm leading-7 text-slate-600"><?= e($faq['a']) ?></p>
        </details>
      <?php endforeach; ?>
    </div>
    <div class="mt-10 rounded-2xl bg-brand-800 p-8 text-center text-white">
      <h2 class="text-xl font-bold">Still have a question?</h2>
      <p class="mt-2 text-sm text-slate-300">The Academy team is happy to help. Call or WhatsApp 0756173796 / 0760315494.</p>
      <a href="<?= route('contact') ?>" class="btn-gold mt-5">Contact us <?= icon('arrow-right', 'h-4 w-4') ?></a>
    </div>
  </div>
</section>
