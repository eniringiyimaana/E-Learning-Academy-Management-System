<?php /** @var array $courses $categories $counts */ ?>
<section class="bg-gradient-to-br from-brand-700 via-brand-700 to-teal-600 py-16 text-white">
  <div class="container-academy">
    <p class="eyebrow text-gold-300">Learning Areas</p>
    <h1 class="mt-3 font-serif text-4xl font-bold text-white sm:text-5xl">Nine learning areas</h1>
    <p class="mt-5 max-w-2xl text-lg text-slate-200">Nine live online programmes, one for each learning area. Every programme has its own details, timetable and certificate—choose one or take them all.</p>
  </div>
</section>

<section class="section-pad bg-white">
  <div class="container-academy">
    <div class="grid gap-6 sm:grid-cols-2">
      <?php foreach ($categories as $index => $cat): ?>
        <article class="card flex flex-col p-7 transition hover:-translate-y-1 hover:shadow-soft">
          <div class="flex items-start justify-between gap-4">
            <span class="grid h-12 w-12 shrink-0 place-items-center rounded-2xl bg-brand-50 text-brand-600"><?= icon($cat['icon'] ?: 'book', 'h-6 w-6') ?></span>
            <span class="text-3xl font-bold text-slate-200"><?= str_pad((string) ($cat['sort_order'] ?? ($index + 1)), 2, '0', STR_PAD_LEFT) ?></span>
          </div>
          <h2 class="mt-5 text-xl font-bold leading-snug"><?= e($cat['name']) ?></h2>
          <p class="mt-3 flex-1 text-sm leading-7 text-slate-600"><?= e($cat['description']) ?></p>
          <div class="mt-6 flex items-center justify-between border-t border-slate-100 pt-4">
            <span class="text-xs font-semibold text-slate-400">UGX 50,000</span>
            <a href="<?= route('course', ['slug' => $cat['slug']]) ?>" class="inline-flex items-center gap-2 text-sm font-semibold text-brand-700">Programme details <?= icon('arrow-right', 'h-4 w-4') ?></a>
          </div>
        </article>
      <?php endforeach; ?>
    </div>
  </div>
</section>

<?php if ($courses): ?>
<section class="bg-slate-50 py-16">
  <div class="container-academy">
    <div class="flex flex-wrap items-end justify-between gap-4">
      <div class="max-w-2xl">
        <p class="eyebrow">All Programmes</p>
        <h2 class="section-title">Choose your programme</h2>
        <p class="mt-4 text-slate-600">Each learning area is its own live online programme with a UGX 50,000 fee. The current intake runs 13 December 2026 – 31 January 2027.</p>
      </div>
      <span class="text-sm text-slate-500">Showing <strong><?= (int) $pagination['total'] ?></strong> programme(s)</span>
    </div>

    <div class="mt-10 grid gap-6 sm:grid-cols-2 lg:grid-cols-3">
      <?php foreach ($courses as $course): ?>
        <article class="card group flex flex-col overflow-hidden transition hover:-translate-y-1 hover:shadow-soft">
          <div class="relative h-40 overflow-hidden bg-gradient-to-br from-brand-700 to-teal-700">
            <div class="grid-pattern absolute inset-0 opacity-30"></div>
            <?php if (!empty($course['thumbnail'])): ?>
              <img class="h-full w-full object-cover" src="<?= e(upload_url($course['thumbnail'])) ?>" alt="<?= e($course['title']) ?>">
            <?php else: ?>
              <div class="grid h-full place-items-center text-4xl font-bold text-white/20"><?= e(strtoupper(substr($course['code'], 0, 3))) ?></div>
            <?php endif; ?>
            <span class="absolute left-4 top-4 rounded-full bg-white px-3 py-1 text-[11px] font-bold text-brand-700"><?= e($course['category_name']) ?></span>
          </div>
          <div class="flex flex-1 flex-col p-6">
            <p class="text-xs font-semibold uppercase tracking-wider text-slate-400"><?= e($course['code']) ?> · <?= e(ucfirst(str_replace('_', ' ', $course['level']))) ?></p>
            <h3 class="mt-2 text-lg font-bold leading-snug group-hover:text-brand-700"><?= e($course['title']) ?></h3>
            <p class="mt-2 line-clamp-2 flex-1 text-sm text-slate-500"><?= e($course['subtitle'] ?: $course['description']) ?></p>
            <div class="mt-4 flex items-center justify-between text-xs text-slate-500">
              <span class="flex items-center gap-1"><?= icon('clock', 'h-4 w-4') ?> <?= (int) $course['duration_hours'] ?> hours</span>
              <span class="flex items-center gap-1"><?= icon('user', 'h-4 w-4') ?> <?= e($course['instructor_name'] ?? ' YCBN team') ?></span>
            </div>
            <div class="mt-5 flex items-center justify-between border-t border-slate-100 pt-4">
              <div>
                <p class="text-lg font-bold text-brand-700"><?= (float) $course['price'] > 0 ? e(money($course['price'])) : 'Free' ?></p>
                <?php if (!empty($course['old_price'])): ?><p class="text-xs text-slate-400 line-through"><?= e(money($course['old_price'])) ?></p><?php endif; ?>
              </div>
              <a href="<?= route('course', ['slug' => $course['slug']]) ?>" class="btn-primary btn-sm">Course details</a>            </div>
          </div>
        </article>
      <?php endforeach; ?>
    </div>
    <?php partial('pagination', ['pagination' => $pagination, 'label' => 'courses']); ?>
  </div>
</section>
<?php endif; ?>

<section class="bg-brand-800 py-14 text-center text-white">
  <div class="container-academy">
    <h2 class="font-serif text-3xl font-bold text-white">Ready to join the Academy?</h2>
    <p class="mt-3 text-slate-200">Registration is open for the current holiday intake.</p>
    <a href="<?= route('admissions') ?>" class="btn-gold mt-6">How to register <?= icon('arrow-right', 'h-4 w-4') ?></a>
  </div>
</section>
