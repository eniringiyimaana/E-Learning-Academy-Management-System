<?php /** @var array $categories */ ?>
<section class="bg-gradient-to-br from-brand-700 via-brand-700 to-teal-600 py-20 text-white">
  <div class="container-academy">
    <p class="eyebrow text-gold-300">How to Register</p>
    <h1 class="mt-3 font-serif text-4xl font-bold text-white sm:text-5xl">Join the Academy</h1>
    <p class="mt-5 max-w-2xl text-lg text-slate-200">The current intake runs 13 December 2026 – 31 January 2027. The fee is shown on the programme page. Payment is made to YCBN's official Airtel Money Pay merchant account.</p>
  </div>
</section>

<section class="section-pad bg-white">
  <div class="container-academy grid gap-12 lg:grid-cols-2">
    <div>
      <h2 class="section-title">How to Register</h2>
      <ol class="mt-8 space-y-6">
        <?php foreach ([
          ['Pay the registration fee', 'Dial *185*9#, select Pay / Merchant Payment and enter Merchant ID 7254276. Confirm the account name reads Youth Capacity Building Network, enter the amount shown on the programme page and complete with your PIN. Keep the confirmation message as your receipt.'],
          ['Send your details', 'Send your full name and a screenshot or details of the payment confirmation to info@ycbn.org, or by WhatsApp / call to 0756173796 or 0760315494.'],
          ['Create your portal account', 'Register as a student on this portal using the same name and email address so our team can match your payment to your account.'],
          ['Receive your joining link', 'Our team confirms your payment and registers you for the programme. You receive the joining link and session timetable before your intake begins.'],
          ['Join the live sessions', 'Join the live online sessions from wherever you are. Take part in the exercises and consultation time. Your timetable and joining details are shared before the intake begins.'],
        ] as $index => [$heading, $text]): ?>
          <li class="flex gap-4">
            <span class="grid h-10 w-10 shrink-0 place-items-center rounded-xl bg-brand-600 font-bold text-white"><?= $index + 1 ?></span>
            <div><h3 class="font-semibold text-slate-900"><?= e($heading) ?></h3><p class="mt-1 text-sm leading-6 text-slate-500"><?= e($text) ?></p></div>
          </li>
        <?php endforeach; ?>
      </ol>
    </div>
    <div class="card h-fit p-7">
      <h2 class="text-2xl font-bold">Who can enroll?</h2>
      <p class="mt-2 text-sm text-slate-600">The Academy is open to young people and students at every stage. There is no enrolment, qualification or employer requirement.</p>
      <ul class="mt-5 space-y-3 text-sm text-slate-600">
        <?php foreach ([
          'Secondary school students on holiday',
          'University students',
          'School leavers',
          'Young people eager to learn practical skills for their next step',
        ] as $item): ?>
          <li class="flex items-start gap-2"><?= icon('check-circle', 'mt-0.5 h-5 w-5 shrink-0 text-emerald-600') ?> <?= e($item) ?></li>
        <?php endforeach; ?>
      </ul>
      <p class="mt-5 text-xs leading-5 text-slate-500">You will need a phone, tablet or computer with an internet connection and time to attend the live online sessions in your intake.</p>
      <div class="mt-7 rounded-xl bg-brand-50 p-5">
        <p class="text-sm font-semibold text-brand-900">Payment details</p>
        <p class="mt-1 text-xs leading-5 text-brand-800"><?= e(setting('payment_instructions', '')) ?></p>
      </div>
      <div class="mt-5 rounded-xl bg-gold-50 p-5">
        <p class="text-sm font-semibold text-gold-900">Fee should not be a barrier</p>
        <p class="mt-1 text-xs leading-5 text-gold-900">Where the fee is not affordable, YCBN works with donors and partners to make supported places available. Contact us before the intake starts.</p>
      </div>
      <a href="<?= route('register') ?>" class="btn-primary btn-block mt-7">Register now <?= icon('arrow-right', 'h-4 w-4') ?></a>
      <a href="https://wa.me/256760315494" target="_blank" rel="noopener" class="btn-ghost btn-block mt-2">Need help? Message us</a>
    </div>
  </div>
</section>

<section class="section-pad bg-slate-50">
  <div class="container-academy">
    <h2 class="text-2xl font-bold">The nine learning areas</h2>
    <p class="mt-2 text-sm text-slate-600">All nine areas are included in the single registration fee.</p>
    <div class="mt-6 grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
      <?php foreach ($categories as $cat): ?>
        <a href="<?= route('programmes') ?>" class="card flex items-center gap-3 p-5 hover:shadow-soft">
          <span class="grid h-10 w-10 shrink-0 place-items-center rounded-xl bg-brand-50 text-brand-600"><?= icon($cat['icon'] ?: 'book', 'h-5 w-5') ?></span>
          <span class="text-sm font-semibold"><?= e($cat['name']) ?></span>
        </a>
      <?php endforeach; ?>
    </div>
  </div>
</section>
