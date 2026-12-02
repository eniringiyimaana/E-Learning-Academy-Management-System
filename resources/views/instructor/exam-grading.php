<?php /** @var array $rows */ ?>
<div class="mb-7"><h2 class="text-2xl font-bold">Manual Exam Grading</h2><p class="mt-1 text-sm text-slate-500">Grade essay and short-answer responses that require human review.</p></div>
<?php if (!$rows): ?>
  <div class="card p-14 text-center"><?= icon('check-circle', 'mx-auto h-12 w-12 text-emerald-500') ?><h3 class="mt-4 text-lg font-bold">All caught up</h3><p class="mt-2 text-sm text-slate-500">No essay answers are waiting for grading.</p></div>
<?php else: ?>
  <div class="space-y-5">
    <?php foreach ($rows as $row): ?>
      <article class="card p-6">
        <div class="flex flex-wrap items-start justify-between gap-3">
          <div>
            <p class="text-xs font-semibold uppercase tracking-wider text-brand-600"><?= e($row['course_title']) ?> · <?= e($row['exam_title']) ?></p>
            <h3 class="mt-1 font-bold"><?= e($row['student_name']) ?></h3>
          </div>
          <span class="chip">Maximum <?= e($row['max_points']) ?> marks</span>
        </div>
        <div class="mt-4 rounded-xl bg-slate-50 p-4">
          <p class="text-xs font-semibold text-slate-500">Question</p>
          <p class="mt-1 text-sm text-slate-800"><?= e($row['question']) ?></p>
          <p class="mt-4 text-xs font-semibold text-slate-500">Student answer</p>
          <p class="mt-1 whitespace-pre-line text-sm leading-7 text-slate-700"><?= e($row['answer_text'] ?: 'No answer provided.') ?></p>
        </div>
        <form method="post" action="<?= route('instructor/grade-exam-answer') ?>" class="mt-5 flex flex-wrap items-end gap-3">
          <?= csrf_field() ?><input type="hidden" name="id" value="<?= (int) $row['id'] ?>">
          <div><label class="form-label" for="points-<?= (int) $row['id'] ?>">Awarded marks</label><input class="form-input w-32" type="number" step="0.01" min="0" max="<?= e($row['max_points']) ?>" id="points-<?= (int) $row['id'] ?>" name="points" value="<?= e($row['max_points']) ?>" required></div>
          <button class="btn-primary" type="submit"><?= icon('check', 'h-4 w-4') ?> Save grade</button>
        </form>
      </article>
    <?php endforeach; ?>
  </div>
  <?php partial('pagination', ['pagination' => $pagination, 'label' => 'answers awaiting grading']); ?>
<?php endif; ?>
