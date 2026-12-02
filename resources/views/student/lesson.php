<?php /** @var array $lesson $course $enrollment $materials $previous $next */ ?>
<div class="mb-5 flex flex-wrap items-center justify-between gap-3">
  <div>
    <a href="<?= route('student/course&id=' . $course['id']) ?>" class="inline-flex items-center gap-1 text-xs text-brand-700"><?= icon('arrow-left', 'h-4 w-4') ?> <?= e($course['title']) ?></a>
    <h2 class="mt-2 text-2xl font-bold"><?= e($lesson['title']) ?></h2>
    <p class="mt-1 text-xs text-slate-500"><?= duration_text((int) $lesson['duration_minutes']) ?> · Lesson <?= (int) $lesson['id'] ?></p>
  </div>
  <?php if ($isDone): ?><span class="chip bg-emerald-50 text-emerald-700"><?= icon('check-circle', 'h-4 w-4') ?> Completed</span><?php endif; ?>
</div>

<div class="grid gap-6 xl:grid-cols-[1fr_300px]">
  <div class="space-y-6">
    <section class="card overflow-hidden">
      <?php if (!empty($lesson['video_url'])): ?>
        <div class="aspect-video w-full bg-slate-900">
          <iframe class="h-full w-full" src="<?= e($lesson['video_url']) ?>" title="<?= e($lesson['title']) ?>" allowfullscreen loading="lazy"></iframe>
        </div>
      <?php elseif (!empty($lesson['video_file'])): ?>
        <video class="w-full" controls><source src="<?= e(upload_url($lesson['video_file'])) ?>"></video>
      <?php else: ?>
        <div class="grid aspect-video place-items-center bg-gradient-to-br from-brand-800 to-brand-950 text-white/30"><?= icon('video', 'h-16 w-16') ?></div>
      <?php endif; ?>
      <div class="p-6">
        <h3 class="font-bold">Lesson overview</h3>
        <p class="mt-2 whitespace-pre-line text-sm leading-7 text-slate-600"><?= e($lesson['description'] ?: 'Work through this lesson and complete the activities below.') ?></p>
        <?php if ($lesson['content']): ?>
          <div class="prose mt-5 max-w-none text-sm leading-7 text-slate-700"><?= nl2br(e($lesson['content'])) ?></div>
        <?php endif; ?>
      </div>
    </section>

    <div class="flex flex-wrap items-center justify-between gap-3">
      <?php if ($previous): ?>
        <a href="<?= route('student/lesson', ['id' => $previous['id'], 'course' => $course['id']]) ?>" class="btn-outline"><?= icon('arrow-left', 'h-4 w-4') ?> Previous lesson</a>
      <?php else: ?><span></span><?php endif; ?>
      <?php if (!$isDone): ?>
        <form method="post" action="<?= route('student/lesson-complete') ?>">
          <?= csrf_field() ?>
          <input type="hidden" name="id" value="<?= (int) $lesson['id'] ?>"><input type="hidden" name="course" value="<?= (int) $course['id'] ?>">
          <button class="btn-primary" type="submit"><?= icon('check', 'h-4 w-4') ?> Mark as complete</button>
        </form>
      <?php else: ?>
        <span class="chip bg-emerald-50 text-emerald-700"><?= icon('check', 'h-4 w-4') ?> Marked complete</span>
      <?php endif; ?>
      <?php if ($next): ?>
        <a href="<?= route('student/lesson', ['id' => $next['id'], 'course' => $course['id']]) ?>" class="btn-outline">Next lesson <?= icon('arrow-right', 'h-4 w-4') ?></a>
      <?php endif; ?>
    </div>
  </div>

  <aside class="space-y-5">
    <div class="card p-5">
      <h3 class="font-bold">Learning Materials</h3>
      <div class="mt-3 space-y-2">
        <?php if (!$materials): ?><p class="text-xs text-slate-500">No materials attached to this lesson.</p><?php endif; ?>
        <?php foreach ($materials as $material): ?>
          <?php $href = $material['external_url'] ?: upload_url($material['file_path']); ?>
          <a href="<?= e($href) ?>" target="_blank" rel="noopener" class="flex items-center gap-3 rounded-xl border border-slate-200 p-3 hover:border-brand-300 hover:bg-brand-50">
            <span class="grid h-9 w-9 shrink-0 place-items-center rounded-lg bg-brand-50 text-brand-600"><?= icon($material['type'] === 'link' ? 'globe' : 'file', 'h-4 w-4') ?></span>
            <span class="min-w-0 flex-1"><span class="block truncate text-xs font-semibold"><?= e($material['title']) ?></span><span class="text-[10px] uppercase text-slate-400"><?= e($material['type']) ?></span></span>
            <?= icon('download', 'h-4 w-4 text-slate-400') ?>
          </a>
        <?php endforeach; ?>
      </div>
    </div>
    <div class="card p-5">
      <h3 class="font-bold">Course Progress</h3>
      <p class="mt-3 text-2xl font-bold text-brand-700"><?= (int) $enrollment['progress_percent'] ?>%</p>
      <div class="progress-track mt-2"><div class="progress-fill" style="width:<?= (int) $enrollment['progress_percent'] ?>%"></div></div>
    </div>
  </aside>
</div>
