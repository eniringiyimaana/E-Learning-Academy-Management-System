<?php /** @var array $course $modules $related */ ?>
<section class="bg-gradient-to-br from-brand-700 via-brand-800 to-teal-700 py-16 text-white">
  <div class="container-academy grid gap-10 lg:grid-cols-[1fr_360px] lg:items-center">
    <div>
      <a href="<?= route('courses') ?>" class="inline-flex items-center gap-1 text-sm text-brand-200 hover:text-white"><?= icon('arrow-left', 'h-4 w-4') ?> All courses</a>
      <div class="mt-5 flex flex-wrap gap-2">
        <span class="rounded-full bg-gold-400 px-3 py-1 text-xs font-bold text-slate-900"><?= e($course['category_name'] ?? 'Course') ?></span>
        <span class="rounded-full bg-white/10 px-3 py-1 text-xs"><?= e(ucfirst(str_replace('_', ' ', $course['level']))) ?></span>
        <span class="rounded-full bg-white/10 px-3 py-1 text-xs"><?= e($course['language']) ?></span>
      </div>
      <h1 class="mt-4 font-serif text-4xl font-bold text-white sm:text-5xl"><?= e($course['title']) ?></h1>
      <p class="mt-4 max-w-2xl text-lg text-slate-200"><?= e($course['subtitle']) ?></p>
      <div class="mt-7 flex flex-wrap gap-6 text-sm text-slate-200">
        <span class="flex items-center gap-2"><?= icon('clock', 'h-5 w-5 text-gold-300') ?> <?= (int) $course['duration_hours'] ?> study hours</span>
        <span class="flex items-center gap-2"><?= icon('star', 'h-5 w-5 text-gold-300') ?> <?= number_format((float) $course['rating'], 1) ?> rating</span>
        <span class="flex items-center gap-2"><?= icon('users', 'h-5 w-5 text-gold-300') ?> <?= (int) $course['enrolled_count'] ?> learners</span>
      </div>
    </div>
    <div class="rounded-3xl border border-white/15 bg-white/10 p-7 backdrop-blur">
      <p class="text-sm text-slate-300">Course investment</p>
      <p class="mt-1 text-4xl font-bold text-gold-300"><?= (float) $course['price'] > 0 ? e(money($course['price'])) : 'Free' ?></p>
      <?php if (!empty($course['old_price'])): ?><p class="text-sm text-slate-400 line-through"><?= e(money($course['old_price'])) ?></p><?php endif; ?>
      <a href="<?= auth()->check() ? route('student/courses') : route('register') ?>" class="btn-gold btn-block mt-6"><?= icon('arrow-right', 'h-5 w-5') ?> <?= auth()->check() ? 'Go to My Courses' : 'Enroll Now' ?></a>
      <p class="mt-3 text-center text-xs text-slate-300">Access is activated after payment verification where applicable.</p>
    </div>
  </div>
</section>

<section class="section-pad bg-white">
  <div class="container-academy grid gap-12 lg:grid-cols-[1fr_340px]">
    <div>
      <h2 class="section-title">About This Course</h2>
      <p class="mt-4 leading-7 text-slate-600"><?= nl2br(e($course['description'])) ?></p>

      <?php if ($course['objectives']): ?>
        <h3 class="mt-9 text-xl font-bold">What you will learn</h3>
        <div class="mt-4 grid gap-3 sm:grid-cols-2">
          <?php foreach (preg_split('/\R|;/u', (string) $course['objectives']) as $objective): ?>
            <?php if (trim($objective) === '') continue; ?>
            <p class="flex items-start gap-2 text-sm text-slate-600"><?= icon('check-circle', 'mt-0.5 h-5 w-5 shrink-0 text-emerald-600') ?> <?= e(ltrim(trim($objective), '-•')) ?></p>
          <?php endforeach; ?>
        </div>
      <?php endif; ?>

      <?php if ($course['requirements']): ?>
        <h3 class="mt-9 text-xl font-bold">Requirements</h3>
        <p class="mt-3 whitespace-pre-line text-sm leading-7 text-slate-600"><?= e($course['requirements']) ?></p>
      <?php endif; ?>

      <h2 class="mt-12 text-2xl font-bold">Course Structure</h2>
      <div class="mt-5 space-y-4">
        <?php if (!$modules): ?><p class="text-sm text-slate-500">Modules will be published soon.</p><?php endif; ?>
        <?php foreach ($modules as $index => $module): ?>
          <div class="card overflow-hidden">
            <div class="flex items-center justify-between bg-slate-50 px-5 py-4">
              <div class="flex items-center gap-3">
                <span class="grid h-8 w-8 place-items-center rounded-lg bg-brand-100 text-xs font-bold text-brand-700"><?= $index + 1 ?></span>
                <div><h3 class="font-semibold text-slate-900"><?= e($module['title']) ?></h3><p class="text-xs text-slate-500"><?= (int) $module['lesson_count'] ?> lessons</p></div>
              </div>
              <?= icon('chevron-down', 'h-5 w-5 text-slate-400') ?>
            </div>
            <ul class="divide-y divide-slate-100">
              <?php foreach ($module['lessons'] as $lesson): ?>
                <li class="flex items-center justify-between px-5 py-3 text-sm">
                  <span class="flex items-center gap-3"><?= icon('play', 'h-4 w-4 text-brand-500') ?> <?= e($lesson['title']) ?></span>
                  <span class="text-xs text-slate-400"><?= duration_text((int) $lesson['duration_minutes']) ?></span>
                </li>
              <?php endforeach; ?>
            </ul>
          </div>
        <?php endforeach; ?>
      </div>
    </div>

    <aside class="space-y-6">
      <?php if (!empty($course['instructor_name'])): ?>
      <div class="card p-6 text-center">
        <div class="mx-auto grid h-16 w-16 place-items-center rounded-2xl bg-gradient-to-br from-brand-500 to-brand-800 text-xl font-bold text-white"><?= e(initials($course['instructor_name'])) ?></div>
        <h3 class="mt-4 font-bold"><?= e($course['instructor_name']) ?></h3>
        <p class="text-xs text-brand-600"><?= e($course['specialization'] ?? 'Course instructor') ?></p>
        <p class="mt-3 text-sm text-slate-500"><?= e(truncate($course['instructor_bio'] ?? '', 180)) ?></p>
      </div>
      <?php endif; ?>
      <div class="card p-6">
        <h3 class="font-bold">At a glance</h3>
        <dl class="mt-4 space-y-3 text-sm">
          <div class="flex justify-between"><dt class="text-slate-500">Course code</dt><dd class="font-medium"><?= e($course['code']) ?></dd></div>
          <div class="flex justify-between"><dt class="text-slate-500">Duration</dt><dd class="font-medium"><?= (int) $course['duration_hours'] ?> hours</dd></div>
          <div class="flex justify-between"><dt class="text-slate-500">Completion rule</dt><dd class="font-medium"><?= (int) $course['completion_rule'] ?>%</dd></div>
          <div class="flex justify-between"><dt class="text-slate-500">Language</dt><dd class="font-medium"><?= e($course['language']) ?></dd></div>
        </dl>
      </div>
    </aside>
  </div>
</section>

<?php if ($reviews): ?>
<section class="section-pad">
  <div class="container-academy"><h2 class="text-2xl font-bold">Student reviews</h2>
    <div class="mt-6 grid gap-5 md:grid-cols-2 lg:grid-cols-3">
      <?php foreach ($reviews as $review): ?>
        <article class="card p-6"><div class="flex items-center justify-between"><h3 class="font-semibold"><?= e($review['student_name']) ?></h3><span class="text-sm text-amber-500"><?= str_repeat('★', (int) $review['rating']) ?></span></div><p class="mt-2 text-sm font-semibold"><?= e($review['title']) ?></p><p class="mt-2 text-sm leading-6 text-slate-600"><?= e(truncate($review['body'], 220)) ?></p><p class="mt-3 text-xs text-slate-400"><?= date_fmt($review['created_at']) ?></p></article>
      <?php endforeach; ?>
    </div>
  </div>
</section>
<?php endif; ?>

<?php if ($related): ?>
<section class="section-pad bg-slate-50">
  <div class="container-academy">
    <h2 class="text-2xl font-bold">Related courses</h2>
    <div class="mt-6 grid gap-5 sm:grid-cols-2 lg:grid-cols-3">
      <?php foreach ($related as $item): ?>
        <a href="<?= route('course', ['slug' => $item['slug']]) ?>" class="card flex items-center gap-4 p-5 transition hover:shadow-soft">
          <span class="grid h-12 w-12 place-items-center rounded-xl bg-brand-50 text-brand-600"><?= icon('book', 'h-5 w-5') ?></span>
          <span><span class="block text-sm font-semibold text-slate-900"><?= e($item['title']) ?></span><span class="text-xs text-slate-500"><?= (float) $item['price'] > 0 ? e(money($item['price'])) : 'Free' ?></span></span>
        </a>
      <?php endforeach; ?>
    </div>
  </div>
</section>
<?php endif; ?>
