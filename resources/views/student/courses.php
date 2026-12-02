<?php /** @var array $enrolled $available */ ?>
<div class="flex flex-col gap-3 sm:flex-row sm:items-center sm:justify-between">
  <div><h2 class="text-2xl font-bold">My Courses</h2><p class="mt-1 text-sm text-slate-500">Continue learning or discover your next programme.</p></div>
  <a href="<?= route('courses') ?>" class="btn-outline"><?= icon('globe', 'h-4 w-4') ?> Public catalogue</a>
</div>

<section class="mt-7">
  <h3 class="mb-4 text-lg font-bold">Enrolled (<?= count($enrolled) ?>)</h3>
  <?php if (!$enrolled): ?>
    <div class="card p-12 text-center"><?= icon('book', 'mx-auto h-10 w-10 text-slate-300') ?><p class="mt-3 text-sm text-slate-500">You have not enrolled yet. Choose a course below.</p></div>
  <?php else: ?>
    <div class="grid gap-5 md:grid-cols-2 xl:grid-cols-3">
      <?php foreach ($enrolled as $row): ?>
        <?php $locked = !in_array($row['payment_status'], ['verified', 'not_required'], true)
            || !in_array($row['status'], ['active', 'completed'], true); ?>
        <article class="card overflow-hidden">
          <div class="h-28 bg-gradient-to-br from-brand-700 to-brand-950 p-5">
            <p class="text-xs font-semibold uppercase tracking-wider text-brand-200"><?= e($row['code']) ?></p>
            <p class="mt-1 text-sm font-semibold text-white"><?= e($row['category_name']) ?></p>
          </div>
          <div class="p-5">
            <div class="flex items-start justify-between gap-2"><h4 class="font-bold leading-snug"><?= e($row['title']) ?></h4><?= status_badge($row['status']) ?></div>
            <div class="progress-track mt-5"><div class="progress-fill" style="width:<?= (int) $row['progress_percent'] ?>%"></div></div>
            <div class="mt-2 flex justify-between text-xs text-slate-500"><span>Progress</span><span class="font-semibold text-brand-700"><?= (int) $row['progress_percent'] ?>%</span></div>
            <div class="mt-4 flex items-center justify-between border-t border-slate-100 pt-4">
              <span class="text-xs text-slate-500"><?= e(money($row['price'])) ?> · <?= (int) $row['duration_hours'] ?> hrs</span>
              <?php if ($locked): ?>
                <a href="<?= route('student/payments') ?>" class="btn-outline btn-sm">Payment pending</a>
              <?php else: ?>
                <a href="<?= route('student/course&id=' . (int) $row['course_id']) ?>" class="btn-primary btn-sm">Open course</a>
              <?php endif; ?>
            </div>
            <?php if (!empty($row['admission_letter_id'])): ?>
              <a href="<?= route('student/admission-letter&id=' . (int) $row['admission_letter_id']) ?>" class="mt-3 block text-center text-xs font-semibold text-brand-600 hover:underline">
                Admission letter: <?= e($row['letter_number']) ?> →
              </a>
            <?php else: ?>
              <a href="<?= route('student/admission-letters') ?>" class="mt-3 block text-center text-xs font-semibold text-brand-600 hover:underline">View admission letters →</a>
            <?php endif; ?>
            <?php if ($locked && $row['payment_status'] === 'pending'): ?>
              <p class="mt-3 text-center text-xs text-amber-600">Access opens once your payment is confirmed.</p>
            <?php endif; ?>
          </div>
        </article>
      <?php endforeach; ?>
    </div>
    <?php partial('pagination', ['pagination' => $enrolledPager, 'label' => 'enrolled courses']); ?>
  <?php endif; ?>
</section>

<section class="mt-10">
  <h3 class="mb-4 text-lg font-bold">Available Courses</h3>
  <?php if (!$available): ?><p class="text-sm text-slate-500">You are enrolled in every published course.</p><?php endif; ?>
  <div class="grid gap-5 md:grid-cols-2 xl:grid-cols-3">
    <?php foreach ($available as $course): ?>
      <article class="card flex flex-col p-5">
        <div class="flex items-center justify-between text-xs text-slate-500"><span class="chip"><?= e($course['category_name']) ?></span><span><?= e(ucfirst(str_replace('_', ' ', $course['level']))) ?></span></div>
        <h4 class="mt-3 font-bold leading-snug"><?= e($course['title']) ?></h4>
        <p class="mt-2 line-clamp-2 flex-1 text-sm text-slate-500"><?= e($course['subtitle'] ?: $course['description']) ?></p>
        <p class="mt-3 text-xs text-slate-500">By <?= e($course['instructor_name'] ?: 'Our Academy team') ?> · <?= (int) $course['duration_hours'] ?> hours</p>
        <form method="post" class="mt-4 flex items-center justify-between border-t border-slate-100 pt-4">
          <?= csrf_field() ?>
          <input type="hidden" name="action" value="enroll"><input type="hidden" name="course_id" value="<?= (int) $course['id'] ?>">
          <span class="text-lg font-bold text-brand-700"><?= (float) $course['price'] > 0 ? e(money($course['price'])) : 'Free' ?></span>
          <button class="btn-primary btn-sm" type="submit"><?= icon('plus', 'h-4 w-4') ?> Enroll</button>
        </form>
      </article>
    <?php endforeach; ?>
  </div>
  <?php partial('pagination', ['pagination' => $availablePager, 'label' => 'available courses']); ?>
</section>
