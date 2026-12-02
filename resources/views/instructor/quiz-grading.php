<?php /** @var array $rows */ ?>
<div class="mb-7"><h2 class="text-2xl font-bold">Quiz grading</h2><p class="mt-1 text-sm text-slate-500">Written answers waiting for a teacher's decision.</p></div>
<section class="card divide-y divide-slate-100">
  <?php if (!$rows): ?><p class="p-10 text-center text-sm text-slate-500">Nothing to grade.</p><?php endif; ?>
  <?php foreach ($rows as $row): ?>
  <article class="p-6">
    <div class="flex flex-wrap items-center justify-between gap-2"><h3 class="font-semibold"><?= e($row['student_name']) ?> · <?= e($row['quiz_title']) ?></h3><span class="chip">Max <?= (float) $row['points'] ?> points</span></div>
    <p class="mt-2 text-sm text-slate-700"><?= e($row['question']) ?></p>
    <p class="mt-2 rounded-xl bg-slate-50 p-4 text-sm leading-7 text-slate-700"><?= e($row['answer_text'] ?: 'No written answer.') ?></p>
    <form method="post" action="<?= route('instructor/quiz-grade') ?>" class="mt-4 flex flex-wrap gap-3"><?= csrf_field() ?><input type="hidden" name="id" value="<?= (int) $row['answer_id'] ?>"><input class="form-input w-32" type="number" step="0.5" name="points" max="<?= (float) $row['points'] ?>" value="<?= (float) $row['points'] ?>"><button class="btn-primary btn-sm"><?= icon('check', 'h-4 w-4') ?> Award points</button></form>
  </article>
  <?php endforeach; ?>
</section>
