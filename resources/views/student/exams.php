<?php /** @var array $rows */ ?>
<div class="mb-7"><h2 class="text-2xl font-bold">Examinations</h2><p class="mt-1 text-sm text-slate-500">Take your assessments and review available attempts.</p></div>
<div class="grid gap-5 md:grid-cols-2 xl:grid-cols-3">
  <?php if (!$rows): ?><div class="card p-12 text-center text-sm text-slate-500">No examinations are available for your courses.</div><?php endif; ?>
  <?php foreach ($rows as $row): ?>
    <article class="card flex flex-col p-6">
      <div class="flex items-start justify-between gap-3">
        <span class="grid h-11 w-11 place-items-center rounded-xl bg-rose-50 text-rose-600"><?= icon('file', 'h-5 w-5') ?></span>
        <?php if ($row['attempts'] > 0): ?><span class="chip"><?= (int) $row['attempts'] ?> / <?= (int) $row['max_attempts'] ?> attempts</span><?php endif; ?>
      </div>
      <h3 class="mt-4 font-bold leading-snug"><?= e($row['title']) ?></h3>
      <p class="mt-1 text-xs text-brand-600"><?= e($row['course_title']) ?></p>
      <p class="mt-3 line-clamp-2 flex-1 text-sm text-slate-500"><?= e($row['description']) ?></p>
      <div class="mt-4 grid grid-cols-3 gap-2 text-center text-xs">
        <div class="rounded-lg bg-slate-50 p-2"><p class="font-bold text-slate-900"><?= (int) $row['duration_minutes'] ?></p><p class="text-slate-400">minutes</p></div>
        <div class="rounded-lg bg-slate-50 p-2"><p class="font-bold text-slate-900"><?= e($row['pass_score']) ?></p><p class="text-slate-400">pass mark</p></div>
        <div class="rounded-lg bg-slate-50 p-2"><p class="font-bold text-slate-900"><?= e($row['max_score']) ?></p><p class="text-slate-400">total marks</p></div>
      </div>
      <?php if ($row['best'] !== null): ?><p class="mt-3 text-xs">Best score: <strong class="text-brand-700"><?= number_format((float) $row['best'], 0) ?></strong></p><?php endif; ?>
      <?php
        $locked = ((int) $row['prevent_duplicate'] === 1 && (int) $row['submitted'] > 0)
                  || (int) $row['attempts'] >= (int) $row['max_attempts'];
      ?>
      <?php if ($locked): ?>
        <?php if ((int) $row['submitted'] > 0): ?>
          <a href="<?= route('student/results') ?>" class="btn-outline btn-block mt-5"><?= icon('check-circle', 'h-4 w-4') ?> View result</a>
        <?php else: ?>
          <span class="btn-outline btn-block mt-5 cursor-not-allowed opacity-60 text-center">No attempts remaining</span>
        <?php endif; ?>
      <?php else: ?>
        <a href="<?= route('student/exam&id=' . $row['id']) ?>" class="btn-primary btn-block mt-5"><?= $row['attempts'] > 0 ? 'Continue / Retake' : 'Start examination' ?></a>
      <?php endif; ?>
    </article>
  <?php endforeach; ?>
</div>
<?php partial('pagination', ['pagination' => $pagination, 'label' => 'examinations']); ?>
