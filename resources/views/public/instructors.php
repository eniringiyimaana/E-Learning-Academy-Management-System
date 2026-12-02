<?php /** @var array $instructors */ ?>
<section class="bg-gradient-to-br from-brand-700 via-brand-700 to-teal-600 py-20 text-white">
  <div class="container-academy">
    <p class="eyebrow text-gold-300">Facilitators</p>
    <h1 class="mt-3 font-serif text-4xl font-bold text-white sm:text-5xl">Meet the Facilitators</h1>
    <p class="mt-5 max-w-2xl text-lg text-slate-200">Experienced facilitators guiding the Academy learning areas and live consultation sessions.</p>
  </div>
</section>

<section class="section-pad bg-white">
  <div class="container-academy grid gap-7 sm:grid-cols-2 lg:grid-cols-3">
    <?php if (!$instructors): ?><p class="text-slate-500">Instructor profiles will be available soon.</p><?php endif; ?>
    <?php foreach ($instructors as $instructor): ?>
      <article class="card overflow-hidden">
        <div class="flex h-36 items-center justify-center bg-gradient-to-br from-brand-600 to-brand-950 text-5xl font-bold text-white/30">
          <?= e(initials($instructor['first_name'] . ' ' . $instructor['last_name'])) ?>
        </div>
        <div class="p-6">
          <h2 class="text-xl font-bold"><?= e($instructor['first_name'] . ' ' . $instructor['last_name']) ?></h2>
          <p class="mt-1 text-sm font-semibold text-brand-600"><?= e($instructor['specialization'] ?: 'Instructor') ?></p>
          <p class="mt-3 line-clamp-3 text-sm leading-6 text-slate-500"><?= e($instructor['bio'] ?: 'Dedicated to helping every participant reach their potential.') ?></p>
          <p class="mt-4 whitespace-pre-line text-xs text-slate-500"><?= e($instructor['qualifications']) ?></p>
          <div class="mt-5 flex gap-3 border-t border-slate-100 pt-4 text-xs">
            <span class="chip"><?= (int) $instructor['years_experience'] ?> years experience</span>
            <span class="chip"><?= (int) $instructor['course_count'] ?> areas</span>
            <span class="chip"><?= (int) $instructor['student_count'] ?> learners</span>
          </div>
        </div>
      </article>
    <?php endforeach; ?>
  </div>
  <div class="container-academy">
    <?php partial('pagination', ['pagination' => $pagination, 'label' => 'instructors']); ?>
  </div>
</section>
