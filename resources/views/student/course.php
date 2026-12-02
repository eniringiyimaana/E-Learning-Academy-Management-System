<?php /** @var array $course $enrollment $modules $assignments $exams $quizzes $review */ ?>
<div class="mb-6 flex flex-col gap-4 sm:flex-row sm:items-start sm:justify-between">
  <div>
    <a href="<?= route('student/courses') ?>" class="inline-flex items-center gap-1 text-xs text-brand-700"><?= icon('arrow-left', 'h-4 w-4') ?> My courses</a>
    <h2 class="mt-2 text-2xl font-bold"><?= e($course['title']) ?></h2>
    <p class="mt-1 text-sm text-slate-500"><?= e($course['code']) ?> · <?= e($course['category_name']) ?> · <?= e($course['instructor_name']) ?></p>
  </div>
  <?= status_badge($enrollment['status']) ?>
</div>

<div class="grid gap-6 xl:grid-cols-[1fr_330px]">
  <div class="space-y-5">
    <?php foreach ($modules as $index => $module): ?>
      <section class="card overflow-hidden">
        <div class="flex items-center justify-between bg-slate-50 px-5 py-4">
          <div class="flex items-center gap-3">
            <span class="grid h-9 w-9 place-items-center rounded-lg bg-brand-600 text-sm font-bold text-white"><?= $index + 1 ?></span>
            <div><h3 class="font-bold"><?= e($module['title']) ?></h3><p class="text-xs text-slate-500"><?= (int) $module['lesson_count'] ?> lessons</p></div>
          </div>
          <?= icon('layer', 'h-5 w-5 text-slate-400') ?>
        </div>
        <ul class="divide-y divide-slate-100">
          <?php foreach ($module['lessons'] as $lesson): ?>
            <li>
              <a href="<?= route('student/lesson', ['id' => $lesson['id'], 'course' => $course['id']]) ?>" class="flex items-center gap-3 px-5 py-3.5 transition hover:bg-brand-50/40">
                <span class="grid h-8 w-8 shrink-0 place-items-center rounded-full <?= $lesson['is_done'] ? 'bg-emerald-100 text-emerald-600' : 'bg-slate-100 text-slate-500' ?>">
                  <?= icon($lesson['is_done'] ? 'check' : 'play', 'h-4 w-4') ?>
                </span>
                <span class="min-w-0 flex-1"><span class="block truncate text-sm font-medium"><?= e($lesson['title']) ?></span><span class="text-xs text-slate-400"><?= duration_text((int) $lesson['duration_minutes']) ?></span></span>
                <?= icon('chevron-right', 'h-4 w-4 text-slate-300') ?>
              </a>
            </li>
          <?php endforeach; ?>
          <?php if (!$module['lessons']): ?><li class="p-5 text-sm text-slate-500">No lessons published yet.</li><?php endif; ?>
        </ul>
      </section>
    <?php endforeach; ?>
    <?php if (!$modules): ?><div class="card p-10 text-center text-sm text-slate-500">Course content is being prepared.</div><?php endif; ?>
  </div>

  <aside class="space-y-5">
    <div class="card p-6">
      <h3 class="font-bold">Your Progress</h3>
      <p class="mt-4 text-3xl font-bold text-brand-700"><?= (int) $enrollment['progress_percent'] ?>%</p>
      <div class="progress-track mt-3"><div class="progress-fill" style="width:<?= (int) $enrollment['progress_percent'] ?>%"></div></div>
      <p class="mt-3 text-xs text-slate-500">Complete <?= (int) $course['completion_rule'] ?>% of lessons and pass the final assessment to earn your certificate.</p>
    </div>
    <div class="card p-6">
      <h3 class="font-bold">Assignments</h3>
      <div class="mt-3 space-y-2">
        <?php if (!$assignments): ?><p class="text-xs text-slate-500">No assignments.</p><?php endif; ?>
        <?php foreach ($assignments as $item): ?>
          <a href="<?= route('student/assignment&id=' . $item['id']) ?>" class="flex items-center justify-between gap-2 rounded-lg p-2 text-sm hover:bg-slate-50">
            <span class="truncate"><?= e($item['title']) ?></span><?= icon('arrow-right', 'h-4 w-4 text-slate-400') ?>
          </a>
        <?php endforeach; ?>
      </div>
    </div>
    <div class="card p-6">
      <h3 class="font-bold">Examinations</h3>
      <div class="mt-3 space-y-2">
        <?php if (!$exams): ?><p class="text-xs text-slate-500">No examinations.</p><?php endif; ?>
        <?php foreach ($exams as $item): ?>
          <a href="<?= route('student/exams') ?>" class="flex items-center justify-between gap-2 rounded-lg p-2 text-sm hover:bg-slate-50">
            <span class="truncate"><?= e($item['title']) ?></span><?= icon('arrow-right', 'h-4 w-4 text-slate-400') ?>
          </a>
        <?php endforeach; ?>
      </div>
    </div>
    <div class="card p-6">
      <h3 class="font-bold">Quizzes</h3>
      <div class="mt-3 space-y-2">
        <?php if (!$quizzes): ?><p class="text-xs text-slate-500">No quizzes.</p><?php endif; ?>
        <?php foreach ($quizzes as $item): ?><a href="<?= route('student/quiz', ['id' => $item['id']]) ?>" class="flex items-center justify-between gap-2 rounded-lg p-2 text-sm hover:bg-slate-50"><span class="truncate"><?= e($item['title']) ?></span><?= icon('arrow-right', 'h-4 w-4 text-slate-400') ?></a><?php endforeach; ?>
      </div>
    </div>
    <div class="card p-6">
      <h3 class="font-bold">Rate this course</h3>
      <form method="post" action="<?= route('student/review-save') ?>" class="mt-3 grid gap-3"><?= csrf_field() ?><input type="hidden" name="course_id" value="<?= (int) $course['id'] ?>">
        <select class="form-select" name="rating"><?php for ($i = 5; $i >= 1; $i--): ?><option value="<?= $i ?>" <?= (int) ($review['rating'] ?? 0) === $i ? 'selected' : '' ?>><?= str_repeat('★', $i) ?> <?= $i ?>/5</option><?php endfor; ?></select>
        <input class="form-input" name="title" placeholder="Review title" value="<?= e($review['title'] ?? '') ?>">
        <textarea class="form-textarea" name="body" rows="3" placeholder="What did you think of this course?"><?= e($review['body'] ?? '') ?></textarea>
        <button class="btn-outline btn-sm"><?= icon('send', 'h-4 w-4') ?> <?= $review ? 'Update review' : 'Submit review' ?></button>
        <?php if ($review): ?><p class="text-xs text-slate-400">Status: <?= e($review['status']) ?></p><?php endif; ?>
      </form>
    </div>
  </aside>
</div>
