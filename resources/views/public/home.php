<?php /** @var array $courses $categories $instructors $announcements $stats $testimonials */ ?>
<!-- Hero -->
<section class="hero-pattern relative overflow-hidden bg-gradient-to-br from-brand-800 via-brand-600 to-teal-600 text-white">
  <div class="container-academy relative grid items-center gap-12 py-20 lg:grid-cols-2 lg:py-28">
    <div>
      <span class="inline-flex items-center gap-2 rounded-full border border-white/20 bg-white/10 px-4 py-1.5 text-xs font-semibold uppercase tracking-widest text-brand-100">
        <?= icon('sparkles', 'h-4 w-4 text-gold-300') ?> Live online · Open to youth &amp; students
      </span>
      <h1 class="mt-6 font-serif text-4xl font-bold text-white leading-[1.12] sm:text-5xl lg:text-6xl">
        Career &amp; Leadership<br><span class="text-gold-300">Academy</span>
      </h1>
      <p class="mt-4 text-lg font-semibold text-brand-100">Build your skills · Explore your future · Lead with confidence</p>
      <p class="mt-5 max-w-xl text-base leading-7 text-slate-100 sm:text-lg">
        Continuous programmes from Youth Capacity Building Network, delivered through live online sessions. Nine learning areas — leadership and personal development, AI and digital skills, financial literacy and entrepreneurship, communication and public speaking, career development, digital citizenship and online safety, civic education and social responsibility, climate action and job creation, and personal branding and professional networking — taught live and backed by materials you can revisit anytime.
      </p>
      <div class="mt-8 flex flex-wrap gap-3">
        <a href="<?= route('register') ?>" class="btn-gold"><?= icon('user', 'h-5 w-5') ?> Register Now</a>
        <a href="<?= route('programmes') ?>" class="btn border border-white/40 text-white hover:border-white hover:bg-white/10">Explore Programmes <?= icon('arrow-right', 'h-4 w-4') ?></a>
      </div>
      <div class="mt-10 grid max-w-xl grid-cols-2 gap-4 text-sm text-slate-100">
        <span class="flex items-center gap-2 whitespace-nowrap"><?= icon('video', 'h-5 w-5 shrink-0 text-gold-300') ?> Live online</span>
        <span class="flex items-center gap-2 whitespace-nowrap"><?= icon('calendar', 'h-5 w-5 shrink-0 text-gold-300') ?> <?= e(intake_dates_short()) ?></span>
        <span class="flex items-center gap-2 whitespace-nowrap"><?= icon('clock', 'h-5 w-5 shrink-0 text-gold-300') ?> Learn at your pace</span>
        <span class="flex items-center gap-2 whitespace-nowrap"><?= icon('award', 'h-5 w-5 shrink-0 text-gold-300') ?> YCBN certificate</span>
      </div>
    </div>

    <div class="relative">
      <div class="grid-pattern absolute -inset-6 rounded-3xl opacity-50"></div>
      <div class="relative rounded-3xl border border-white/15 bg-white/10 p-6 shadow-2xl backdrop-blur-lg sm:p-8">
        <div class="flex items-center justify-between gap-3">
          <div class="min-w-0">
            <p class="text-xs font-semibold uppercase tracking-widest text-brand-100">Why learners join</p>
            <h3 class="mt-1 text-lg font-bold text-white sm:text-xl">Practical skills, real guidance</h3>
          </div>
          <span class="grid h-12 w-12 shrink-0 place-items-center rounded-2xl bg-gold-400 text-slate-900"><?= icon('graduation', 'h-6 w-6') ?></span>
        </div>
        <div class="mt-6 grid grid-cols-2 gap-3">
          <div class="rounded-xl bg-white/10 p-4 text-center"><p class="text-2xl font-bold text-gold-300">9</p><p class="mt-1 text-[11px] text-slate-200">Learning areas</p></div>
          <div class="rounded-xl bg-white/10 p-4 text-center"><p class="text-2xl font-bold text-gold-300"><?= (int) $stats['instructors'] ?></p><p class="mt-1 text-[11px] text-slate-200">Facilitators</p></div>
          <div class="rounded-xl bg-white/10 p-4 text-center"><p class="text-2xl font-bold text-gold-300"><?= (int) $stats['courses'] ?></p><p class="mt-1 text-[11px] text-slate-200">Programmes</p></div>
          <div class="rounded-xl bg-white/10 p-4 text-center"><p class="text-2xl font-bold text-gold-300"><?= (int) $stats['certificates'] ?></p><p class="mt-1 text-[11px] text-slate-200">Certificates issued</p></div>
        </div>
        <div class="mt-6 space-y-3">
          <?php foreach (['Learn from experienced facilitators', 'Join live sessions from anywhere', 'Keep practical resources and notes', 'Get guidance on your next step'] as $point): ?>
            <p class="flex items-center gap-3 text-sm text-slate-100"><span class="grid h-6 w-6 shrink-0 place-items-center rounded-full bg-brand-500/40"><?= icon('check', 'h-3.5 w-3.5') ?></span><?= e($point) ?></p>
          <?php endforeach; ?>
        </div>
        <a href="<?= route('courses') ?>" class="mt-7 flex items-center justify-between rounded-xl bg-white px-5 py-3.5 text-sm font-semibold text-brand-800 transition hover:bg-gold-300">
          Browse programmes <?= icon('arrow-right', 'h-4 w-4') ?>
        </a>
      </div>
    </div>
  </div>
</section>

<!-- Quick facts -->
<section class="border-b border-slate-200 bg-white">
  <div class="container-academy grid grid-cols-2 gap-6 py-8 md:grid-cols-4">
    <?php
    $quick = [
      ['9', 'Learning areas', 'book'],
      ['Live', 'Online sessions', 'video'],
      ['Flexible', 'Study schedule', 'clock'],
      [(string) $stats['students'], 'Registered learners', 'users'],
    ];
    foreach ($quick as [$value, $label, $ico]):
    ?>
      <div class="flex items-center gap-3">
        <span class="grid h-11 w-11 shrink-0 place-items-center rounded-xl bg-brand-50 text-brand-600"><?= icon($ico, 'h-5 w-5') ?></span>
        <div><p class="text-lg font-bold text-slate-900 sm:text-2xl"><?= e($value) ?></p><p class="text-xs text-slate-500"><?= e($label) ?></p></div>
      </div>
    <?php endforeach; ?>
  </div>
</section>

<!-- Programme overview -->
<section class="section-pad bg-slate-50">
  <div class="container-academy grid items-center gap-12 lg:grid-cols-2">
    <div>
      <p class="eyebrow">Welcome to the Academy</p>
      <h2 class="section-title">Guidance for every<br>stage of your journey</h2>
      <p class="mt-5 text-base leading-7 text-slate-600"><?= e(setting('about_text', '')) ?></p>
      <p class="mt-4 text-sm leading-7 text-slate-600">The current holiday programme runs from <?= e(intake_dates()) ?>, with live online sessions on Fridays to Sundays, 5:00–6:30 PM (EAT). It is open to young people and students — you do not need a qualification or to be enrolled at a school to take part.</p>
      <div class="mt-7 grid gap-3 sm:grid-cols-2">
        <?php foreach (['Leadership and personal development', 'AI and digital skills', 'Financial literacy and entrepreneurship', 'Communication and public speaking', 'Career development', 'Digital citizenship and online safety', 'Civic education and social responsibility', 'Climate action and job creation', 'Personal branding and professional networking'] as $point): ?>
          <p class="flex items-start gap-2.5 text-sm text-slate-700"><?= icon('check-circle', 'mt-0.5 h-5 w-5 shrink-0 text-brand-600') ?> <?= e($point) ?></p>
        <?php endforeach; ?>
      </div>
      <a href="<?= route('about') ?>" class="btn-outline mt-8">Learn more about YCBN <?= icon('arrow-right', 'h-4 w-4') ?></a>
    </div>
    <div class="relative">
      <div class="aspect-[4/3] overflow-hidden rounded-3xl bg-gradient-to-br from-brand-600 via-brand-800 to-teal-800 p-8 text-white shadow-soft">
        <div class="grid-pattern h-full rounded-2xl opacity-40"></div>
        <div class="absolute inset-0 flex flex-col justify-end p-8 sm:p-10">
          <p class="text-sm font-semibold uppercase tracking-[0.2em] text-gold-300">Open to youth &amp; students</p>
          <p class="mt-3 max-w-sm font-serif text-2xl font-bold leading-snug">Students on holiday, school leavers and young people ready to learn practical skills for their next step.</p>
        </div>
      </div>
      <div class="absolute -bottom-6 -left-4 hidden rounded-2xl border border-slate-100 bg-white p-5 shadow-soft sm:block">
        <p class="text-xl font-bold text-brand-700"><?= e(intake_dates_short()) ?></p>
        <p class="text-xs text-slate-500">7-week holiday programme · Fri–Sun, 5:00–6:30 PM EAT</p>
      </div>
    </div>
  </div>
</section>

<!-- What you will learn -->
<section class="section-pad bg-white">
  <div class="container-academy">
    <div class="max-w-2xl">
      <p class="eyebrow">What You Will Learn</p>
      <h2 class="section-title">Nine learning areas</h2>
      <p class="mt-4 text-slate-600">Each area combines a live session with practical exercises and time for questions, and runs in every programme intake.</p>
    </div>
    <div class="mt-10 grid gap-6 sm:grid-cols-2 lg:grid-cols-4">
      <?php foreach ($categories as $cat): ?>
        <article class="card group p-6 transition hover:-translate-y-1 hover:shadow-soft">
          <span class="grid h-12 w-12 place-items-center rounded-2xl bg-brand-50 text-brand-600 transition group-hover:bg-brand-600 group-hover:text-white"><?= icon($cat['icon'] ?: 'book', 'h-6 w-6') ?></span>
          <h3 class="mt-5 text-base font-bold leading-snug"><?= e($cat['name']) ?></h3>
          <p class="mt-2 text-sm leading-6 text-slate-500"><?= e($cat['description']) ?></p>
        </article>
      <?php endforeach; ?>
    </div>
    <div class="mt-8 text-center">
      <a href="<?= route('programmes') ?>" class="btn-outline"><?= icon('layer', 'h-4 w-4') ?> See the full programme</a>
    </div>
  </div>
</section>

<!-- Who can enroll -->
<section class="section-pad bg-slate-50">
  <div class="container-academy">
    <div class="max-w-2xl">
      <p class="eyebrow">Who can enroll?</p>
      <h2 class="section-title">Open to young people at every stage</h2>
      <p class="mt-4 text-slate-600">No prior qualification, school enrolment or employer sponsorship is required — just the interest to learn practical skills for your next step.</p>
    </div>
    <div class="mt-9 grid gap-5 sm:grid-cols-2 lg:grid-cols-4">
      <?php foreach ([
        ['graduation', 'Secondary school students on holiday', 'Use the break to build skills for school, work and your future.'],
        ['users', 'University students', 'Add practical, job-ready skills to your studies.'],
        ['briefcase', 'School leavers', 'Explore your next step with guidance and confidence.'],
        ['sparkles', 'Young people eager to learn practical skills for their next step', 'Join live sessions and take away skills you can use right away.'],
      ] as [$ico, $heading, $text]): ?>
        <article class="card p-6">
          <span class="grid h-12 w-12 place-items-center rounded-2xl bg-brand-50 text-brand-600"><?= icon($ico, 'h-6 w-6') ?></span>
          <h3 class="mt-5 text-base font-bold leading-snug"><?= e($heading) ?></h3>
          <p class="mt-2 text-sm leading-6 text-slate-500"><?= e($text) ?></p>
        </article>
      <?php endforeach; ?>
    </div>
  </div>
</section>

<!-- How you will learn -->
<section class="section-pad bg-white">
  <div class="container-academy grid gap-12 lg:grid-cols-[1fr_1.2fr] lg:items-center">
    <div>
      <p class="eyebrow">How You'll Learn</p>
      <h2 class="section-title">Flexible, online and practical</h2>
      <p class="mt-4 text-sm leading-7 text-slate-600">Sessions run live online, so you can join from anywhere on a phone, tablet or computer. Materials stay available in your portal, so you can catch up and revisit them at your own pace.</p>
      <p class="mt-4 rounded-xl border border-gold-200 bg-gold-50 p-4 text-sm text-gold-900"><strong>Current intake:</strong> <?= e(intake_dates()) ?>. The fee and joining details are published on the programme page and in announcements. If you miss a live session, contact the team to ask about catch-up options.</p>
    </div>
    <div class="card overflow-hidden">
      <?php foreach ([
        ['Delivery', 'Live online sessions, with materials available in your portal'],
        ['Schedule', intake_dates_short() . ' · Fri–Sun, 5:00–6:30 PM EAT'],
        ['Learning', 'Nine areas, practical exercises and open consultation'],
        ['Support', 'Experienced facilitators and one-to-one guidance'],
        ['Assessment', 'Assignments and short knowledge checks'],
        ['Certificate', 'Awarded on successful completion'],
      ] as $i => [$label, $value]): ?>
        <div class="flex flex-col gap-1 border-b border-slate-100 px-6 py-4 last:border-0 sm:flex-row sm:gap-6 <?= $i % 2 ? 'bg-slate-50/60' : '' ?>">
          <span class="w-40 shrink-0 text-xs font-bold uppercase tracking-wider text-slate-500"><?= e($label) ?></span>
          <span class="text-sm font-medium text-slate-800"><?= e($value) ?></span>
        </div>
      <?php endforeach; ?>
    </div>
  </div>
</section>

<!-- How to join -->
<section class="section-pad bg-gradient-to-br from-brand-800 to-teal-700 text-white">
  <div class="container-academy grid gap-12 lg:grid-cols-2 lg:items-center">
    <div>
      <p class="eyebrow text-gold-300">How to Join</p>
      <h2 class="mt-3 font-serif text-3xl font-bold text-white sm:text-4xl">Three steps to get started</h2>
      <p class="mt-4 text-slate-100">Registration is open for the current holiday intake. Choose a programme, submit your payment reference and our team will activate your access.</p>
      <ol class="mt-8 space-y-5">
        <?php foreach ([
          ['Create your account', 'Register with your name, email and phone number. The Academy is open to learners in Uganda and beyond.'],
          ['Choose a programme', 'Browse the catalogue, open the programme you want and submit your enrolment.'],
          ['Pay and get access', 'Send your payment confirmation using the details below. Once verified, your learning area opens and we share the joining link and session timetable.'],
        ] as $i => [$heading, $text]): ?>
          <li class="flex gap-4">
            <span class="grid h-9 w-9 shrink-0 place-items-center rounded-xl bg-gold-400 font-bold text-slate-900"><?= $i + 1 ?></span>
            <div><h3 class="font-semibold text-white"><?= e($heading) ?></h3><p class="mt-1 text-sm leading-6 text-slate-100"><?= e($text) ?></p></div>
          </li>
        <?php endforeach; ?>
      </ol>
      <div class="mt-8 flex flex-wrap gap-3">
        <a href="<?= route('register') ?>" class="btn-gold"><?= icon('user', 'h-5 w-5') ?> Register on the portal</a>
        <a href="https://wa.me/256760315494" target="_blank" rel="noopener" class="btn border border-white/40 text-white hover:bg-white/10">Message us on WhatsApp</a>
      </div>
    </div>
    <div class="rounded-3xl border border-white/15 bg-white/10 p-7 backdrop-blur-lg">
      <div class="flex items-center justify-between">
        <div><p class="text-xs font-semibold uppercase tracking-widest text-brand-100">Payment &amp; registration</p><p class="mt-1 text-2xl font-bold text-white">Airtel Money Pay</p></div>
        <span class="grid h-14 w-14 place-items-center rounded-2xl bg-gold-400 text-slate-900"><?= icon('card', 'h-7 w-7') ?></span>
      </div>
      <div class="mt-7 space-y-4">
        <div class="rounded-xl bg-white/10 p-5"><p class="text-xs uppercase tracking-wider text-brand-100">Step 1 — Dial this code</p><p class="mt-1 text-2xl font-bold tracking-widest text-white">*185*9#</p></div>
        <div class="rounded-xl bg-white/10 p-5"><p class="text-xs uppercase tracking-wider text-brand-100">Step 2 — Enter our Merchant ID</p><p class="mt-1 text-2xl font-bold tracking-widest text-white">7254276</p><p class="mt-1 text-xs text-slate-200">Account name: Youth Capacity Building Network</p></div>
      </div>
      <p class="mt-6 text-sm leading-6 text-slate-100"><?= e(setting('payment_instructions', '')) ?></p>
      <p class="mt-4 text-sm leading-6 text-slate-100"><strong>The fee should not be a barrier.</strong> YCBN works with donors and partners to make supported places available. <a class="text-gold-300 underline" href="<?= route('contact') ?>">Contact us</a> to discuss an option.</p>
    </div>
  </div>
</section>

<!-- Certificate -->
<section class="section-pad bg-white">
  <div class="container-academy grid gap-10 lg:grid-cols-[1.2fr_1fr] lg:items-center">
    <div class="relative overflow-hidden rounded-3xl bg-gradient-to-br from-brand-700 to-teal-800 p-8 text-white shadow-soft sm:p-10">
      <div class="grid-pattern absolute inset-0 opacity-30"></div>
      <div class="relative">
        <span class="inline-flex items-center gap-2 rounded-full bg-white/10 px-3 py-1 text-xs font-semibold uppercase tracking-widest text-brand-100"><?= icon('award', 'h-4 w-4 text-gold-300') ?> Awarded on completion</span>
        <p class="mt-6 font-serif text-2xl font-bold">YCBN Career &amp; Leadership Academy</p>
        <p class="mt-2 text-sm text-slate-200">A certificate is awarded to participants who successfully complete a programme.</p>
        <div class="mt-8 flex flex-wrap gap-x-10 gap-y-4 text-xs text-slate-300">
          <span>Live learning</span><span>Nine learning areas</span><span>Issued by YCBN</span>
        </div>
      </div>
    </div>
    <div>
      <p class="eyebrow">Certificate of Completion</p>
      <h2 class="section-title">A record of your achievement</h2>
      <p class="mt-4 text-sm leading-7 text-slate-600">Every participant who completes a YCBN Academy programme receives a certificate. It records the learning areas covered and can be included with a CV, a university or scholarship application, a job application, or a professional portfolio.</p>
      <p class="mt-4 text-sm leading-7 text-slate-600">Certificate details, including how and when certificates are issued, are confirmed to registered participants during the programme.</p>
      <a href="<?= route('verify-certificate') ?>" class="btn-outline mt-6"><?= icon('shield', 'h-4 w-4') ?> Verify a certificate</a>
    </div>
  </div>
</section>

<!-- Facilitators -->
<?php if ($instructors): ?>
<section class="section-pad bg-slate-50">
  <div class="container-academy">
    <div class="text-center">
      <p class="eyebrow">Meet Your Facilitators</p>
      <h2 class="section-title">Learn From Experienced Instructors</h2>
    </div>
    <div class="mt-10 grid gap-6 sm:grid-cols-2 lg:grid-cols-4">
      <?php foreach ($instructors as $instructor): ?>
        <article class="card p-6 text-center">
          <div class="mx-auto grid h-20 w-20 place-items-center rounded-2xl bg-gradient-to-br from-brand-500 to-brand-900 text-2xl font-bold text-white">
            <?= e(initials($instructor['first_name'] . ' ' . $instructor['last_name'])) ?>
          </div>
          <h3 class="mt-4 text-base font-bold"><?= e($instructor['first_name'] . ' ' . $instructor['last_name']) ?></h3>
          <p class="mt-1 text-xs font-medium text-brand-600"><?= e($instructor['specialization'] ?: 'Facilitator') ?></p>
          <p class="mt-3 text-xs text-slate-500"><?= (int) $instructor['years_experience'] ?> years experience</p>
        </article>
      <?php endforeach; ?>
    </div>
  </div>
</section>
<?php endif; ?>

<!-- Testimonials -->
<section class="section-pad bg-white">
  <div class="container-academy">
    <div class="text-center">
      <p class="eyebrow">Participant Stories</p>
      <h2 class="section-title">What Our Learners Say</h2>
    </div>
    <div class="mt-10 grid gap-6 md:grid-cols-3">
      <?php foreach ($testimonials as $t): ?>
        <figure class="card p-7">
          <span class="text-3xl text-gold-400"><?= icon('quote', 'h-8 w-8') ?></span>
          <blockquote class="mt-4 text-sm leading-7 text-slate-600">“<?= e($t['quote']) ?>”</blockquote>
          <figcaption class="mt-6 flex items-center gap-3 border-t border-slate-100 pt-5">
            <span class="grid h-10 w-10 place-items-center rounded-full bg-brand-100 text-xs font-bold text-brand-700"><?= e($t['initials']) ?></span>
            <span><span class="block text-sm font-semibold text-slate-900"><?= e($t['name']) ?></span><span class="block text-xs text-slate-500"><?= e($t['role']) ?></span></span>
          </figcaption>
        </figure>
      <?php endforeach; ?>
    </div>
  </div>
</section>

<!-- CTA -->
<section class="bg-gradient-to-r from-brand-600 to-teal-700 py-14 text-white">
  <div class="container-academy flex flex-col items-start justify-between gap-6 md:flex-row md:items-center">
    <div>
      <h2 class="font-serif text-3xl font-bold text-white">Build your skills. Explore your future. Lead with confidence.</h2>
      <p class="mt-2 text-slate-100">Join a YCBN Academy programme and take the next step, whenever you are ready.</p>
    </div>
    <div class="flex flex-wrap gap-3">
      <a href="<?= route('register') ?>" class="btn-gold"><?= icon('user', 'h-5 w-5') ?> Register Now</a>
      <a href="<?= route('contact') ?>" class="btn border border-white/40 text-white hover:bg-white/10">Talk to the Academy team</a>
    </div>
  </div>
</section>

<!-- Latest announcements -->
<section class="section-pad bg-white">
  <div class="container-academy">
    <div class="flex items-end justify-between gap-4">
      <div><p class="eyebrow">Latest News</p><h2 class="section-title">Announcements</h2></div>
      <a href="<?= route('news') ?>" class="btn-ghost hidden sm:inline-flex">All news <?= icon('arrow-right', 'h-4 w-4') ?></a>
    </div>
    <div class="mt-9 grid gap-5 md:grid-cols-3">
      <?php if (!$announcements): ?><p class="text-slate-500">No announcements yet.</p><?php endif; ?>
      <?php foreach ($announcements as $item): ?>
        <article class="card p-6">
          <p class="text-xs font-medium text-brand-600"><?= e(date_fmt($item['published_at'] ?: $item['created_at'])) ?> · <?= e(ucfirst($item['type'])) ?></p>
          <h3 class="mt-2 text-base font-bold leading-snug"><?= e($item['title']) ?></h3>
          <p class="mt-2 line-clamp-3 text-sm text-slate-500"><?= e($item['content']) ?></p>
          <a href="<?= route('news') ?>" class="mt-4 inline-flex items-center gap-1 text-sm font-semibold text-brand-700">Read more <?= icon('arrow-right', 'h-4 w-4') ?></a>
        </article>
      <?php endforeach; ?>
    </div>
  </div>
</section>

<!-- Contact strip -->
<section class="border-t border-slate-200 bg-slate-50 py-12">
  <div class="container-academy grid gap-6 md:grid-cols-3">
    <?php foreach ([
      ['mail', 'Email us', setting('site_email', config('app.email'))],
      ['phone', 'Call or WhatsApp', '0756173796 / 0760315494'],
      ['clock', 'Learning', 'Live online · flexible schedule'],
    ] as [$ico, $heading, $text]): ?>
      <div class="flex items-center gap-4">
        <span class="grid h-12 w-12 place-items-center rounded-xl bg-brand-600 text-white"><?= icon($ico, 'h-5 w-5') ?></span>
        <div><p class="text-sm font-semibold text-slate-900"><?= e($heading) ?></p><p class="text-sm text-slate-500"><?= e($text) ?></p></div>
      </div>
    <?php endforeach; ?>
  </div>
</section>
