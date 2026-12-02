<?php /** @var array $categories */ ?>
<section class="bg-gradient-to-br from-brand-700 via-brand-700 to-teal-600 py-20 text-white">
  <div class="container-academy">
    <p class="eyebrow text-gold-300">About YCBN</p>
    <h1 class="mt-3 max-w-3xl font-serif text-4xl font-bold text-white sm:text-5xl">Youth Capacity Building Network</h1>
    <p class="mt-3 text-lg font-semibold text-gold-300"><?= e(config('app.org_tagline')) ?></p>
    <p class="mt-4 max-w-2xl text-lg text-slate-200">A youth-led development organisation working with young people, communities and schools in Uganda.</p>
  </div>
</section>

<section class="section-pad bg-white">
  <div class="container-academy grid gap-12 lg:grid-cols-2">
    <div>
      <h2 class="section-title">Who We Are</h2>
      <div class="mt-5 space-y-4 text-[15px] leading-7 text-slate-600">
        <p><?= e(setting('about_text', '')) ?></p>
        <p>Youth Capacity Building Network (YCBN) is a youth-led development organisation working with young people, schools and communities to make practical learning accessible, wherever they are.</p>
        <p>The Career &amp; Leadership Academy runs ongoing online programmes across nine learning areas — leadership and personal development, AI and digital skills, financial literacy and entrepreneurship, communication and public speaking, career development, digital citizenship and online safety, civic education and social responsibility, climate action and job creation, and personal branding and professional networking — open to anyone who wants to make a better-informed decision about their next step.</p>
      </div>
    </div>
    <div class="grid gap-4 sm:grid-cols-2">
      <?php foreach ([
        ['target', 'Our Mission', 'To equip young people and communities with the skills, confidence and guidance to make informed decisions about their future.'],
        ['eye', 'Our Vision', 'A generation able to lead with confidence, contribute productively and access opportunity without barriers.'],
        ['shield', 'Safeguarding', 'We work with young people and follow our Safeguarding Policy in every live online session.'],
        ['sparkles', 'Integrity', 'Fair guidance, transparent fees and verified certification in everything we do.'],
      ] as [$ico, $heading, $text]): ?>
        <div class="card p-6">
          <span class="grid h-11 w-11 place-items-center rounded-xl bg-brand-50 text-brand-600"><?= icon($ico, 'h-5 w-5') ?></span>
          <h3 class="mt-4 font-bold text-slate-900"><?= e($heading) ?></h3>
          <p class="mt-2 text-sm leading-6 text-slate-500"><?= e($text) ?></p>
        </div>
      <?php endforeach; ?>
    </div>
  </div>
</section>

<section class="section-pad bg-slate-50">
  <div class="container-academy">
    <div class="text-center"><p class="eyebrow">What We Do</p><h2 class="section-title">Two core areas, six programmes</h2></div>
    <div class="mt-10 grid gap-6 lg:grid-cols-2">
      <?php foreach ([
        ['layer', 'WASH', 'Sustainable WASH interventions designed to improve public health outcomes and community resilience.', ['Safe water access', 'Community sanitation', 'Menstrual health management support']],
        ['briefcase', 'Innovation, Technology & Youth Empowerment', 'Digital transformation and skills training to equip young people with practical, market-relevant competencies.', ['AI and coding', 'Innovation hubs', 'Start-up support']],
      ] as [$ico, $heading, $text, $items]): ?>
        <article class="card p-7 sm:p-8">
          <span class="grid h-12 w-12 place-items-center rounded-2xl bg-brand-50 text-brand-600"><?= icon($ico, 'h-6 w-6') ?></span>
          <h3 class="mt-5 text-xl font-bold"><?= e($heading) ?></h3>
          <p class="mt-2 text-sm leading-7 text-slate-600"><?= e($text) ?></p>
          <ul class="mt-5 flex flex-wrap gap-2">
            <?php foreach ($items as $item): ?><li class="chip"><?= e($item) ?></li><?php endforeach; ?>
          </ul>
        </article>
      <?php endforeach; ?>
    </div>
    <div class="mt-10 grid gap-5 sm:grid-cols-2 lg:grid-cols-4">
      <?php foreach ([
        ['200+', 'People reached with WASH services'],
        ['10+', 'Schools and communities supported'],
        ['250+', 'Youth trained in digital and life skills'],
        ['2025', 'Year established'],
      ] as [$value, $label]): ?>
        <div class="rounded-2xl bg-brand-800 p-6 text-white">
          <p class="text-3xl font-bold text-gold-300"><?= e($value) ?></p>
          <p class="mt-2 text-xs leading-5 text-slate-300"><?= e($label) ?></p>
        </div>
      <?php endforeach; ?>
    </div>
  </div>
</section>

<section class="section-pad bg-white">
  <div class="container-academy">
    <div class="text-center"><p class="eyebrow">The Academy</p><h2 class="section-title">Nine learning areas</h2><p class="mx-auto mt-4 max-w-2xl text-slate-600">Every intake covers all nine areas, taught live online, and finishes with a short assessment for the certificate.</p></div>
    <div class="mt-10 grid gap-5 sm:grid-cols-2 lg:grid-cols-3">
      <?php foreach ($categories as $cat): ?>
        <div class="card flex items-start gap-4 p-6">
          <span class="grid h-11 w-11 shrink-0 place-items-center rounded-xl bg-gold-100 text-gold-700"><?= icon($cat['icon'] ?: 'book', 'h-5 w-5') ?></span>
          <div><h3 class="font-bold"><?= e($cat['name']) ?></h3><p class="mt-1 text-sm text-slate-500"><?= e($cat['description']) ?></p></div>
        </div>
      <?php endforeach; ?>
    </div>
  </div>
</section>

<section class="bg-brand-800 py-14 text-center text-white">
  <h2 class="font-serif text-3xl font-bold text-white">Ready to begin your journey?</h2>
  <a href="<?= route('register') ?>" class="btn-gold mt-6">Register for the Academy <?= icon('arrow-right', 'h-4 w-4') ?></a>
</section>
