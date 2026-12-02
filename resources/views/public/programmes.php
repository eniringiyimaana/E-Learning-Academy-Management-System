<?php /** @var array $categories $counts */ ?>
<section class="bg-gradient-to-br from-brand-700 via-brand-700 to-teal-600 py-20 text-white">
  <div class="container-academy">
    <p class="eyebrow text-gold-300">The Academy</p>
    <h1 class="mt-3 font-serif text-4xl font-bold text-white sm:text-5xl">Career &amp; Leadership Academy</h1>
    <p class="mt-5 max-w-2xl text-lg text-slate-200">Online programmes for youth and students, 13 December 2026 – 31 January 2027. Nine learning areas, experienced facilitators and a YCBN certificate on completion.</p>
    <div class="mt-8 flex flex-wrap gap-3 text-sm">
      <span class="rounded-full border border-white/25 bg-white/10 px-4 py-1.5"><?= e(intake_dates_short()) ?></span>
      <span class="rounded-full border border-white/25 bg-white/10 px-4 py-1.5">Live online sessions</span>
      <span class="rounded-full border border-white/25 bg-white/10 px-4 py-1.5">Open to youth &amp; students</span>
      <span class="rounded-full border border-white/25 bg-white/10 px-4 py-1.5">Certificate on completion</span>
    </div>
  </div>
</section>

<section class="section-pad bg-white">
  <div class="container-academy">
    <div class="max-w-2xl">
      <p class="eyebrow">What You Will Learn</p>
      <h2 class="section-title">Nine learning areas</h2>
      <p class="mt-4 text-slate-600">Each area is its own live online programme with practical exercises, time for questions and a UGX 50,000 fee. Open consultation time is built in throughout. Choose one programme or take them all.</p>
    </div>
    <div class="mt-10 space-y-6">
      <?php foreach ($categories as $index => $cat): ?>
        <article class="card grid gap-6 overflow-hidden md:grid-cols-[1fr_240px] md:items-center">
          <div class="p-7 sm:p-9">
            <span class="grid h-12 w-12 place-items-center rounded-2xl bg-brand-50 text-brand-600"><?= icon($cat['icon'] ?: 'book', 'h-6 w-6') ?></span>
            <h2 class="mt-4 text-2xl font-bold"><?= e($cat['name']) ?></h2>
            <p class="mt-3 max-w-2xl text-sm leading-7 text-slate-600"><?= e($cat['description']) ?></p>
            <div class="mt-5 flex flex-wrap items-center gap-4">
              <span class="chip">Area <?= (int) ($cat['sort_order']) ?> of 9</span>
              <a href="<?= route('course', ['slug' => $cat['slug']]) ?>" class="inline-flex items-center gap-2 text-sm font-semibold text-brand-700">View programme details <?= icon('arrow-right', 'h-4 w-4') ?></a>
            </div>
          </div>
          <div class="flex h-full min-h-[140px] items-center justify-center bg-gradient-to-br from-brand-700 to-brand-950 text-6xl font-bold text-white/15">
            <?= str_pad((string) ($cat['sort_order'] ?? ($index + 1)), 2, '0', STR_PAD_LEFT) ?>
          </div>
        </article>
      <?php endforeach; ?>
    </div>
    <?php partial('pagination', ['pagination' => $pagination, 'label' => 'programme areas']); ?>
  </div>
</section>

<section class="bg-slate-50 py-14">
  <div class="container-academy flex flex-col items-start justify-between gap-6 md:flex-row md:items-center">
    <div><h2 class="text-2xl font-bold">Ready to join?</h2><p class="mt-2 text-sm text-slate-600">Browse the programmes, each with its own details and UGX 50,000 fee, then follow the registration steps.</p></div>
    <div class="flex flex-wrap gap-3">
      <a href="<?= route('courses') ?>" class="btn-outline">Browse programmes <?= icon('arrow-right', 'h-4 w-4') ?></a>
      <a href="<?= route('admissions') ?>" class="btn-primary">How to register <?= icon('arrow-right', 'h-4 w-4') ?></a>
    </div>
  </div>
</section>
