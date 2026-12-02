<?php /** @var array $rows @var array $courses */ ?>
<div class="mb-7"><h2 class="text-2xl font-bold">Question bank</h2><p class="mt-1 text-sm text-slate-500">Reusable questions for quizzes and exams.</p></div>
<section class="card mb-7 p-6"><h3 class="font-bold">Add question</h3><form method="post" action="<?= route('instructor/question-bank-save') ?>" class="mt-4 grid gap-4 sm:grid-cols-2"><?= csrf_field() ?><input type="hidden" name="id" value="0">
  <select class="form-select" name="type"><option value="multiple_choice">Multiple choice</option><option value="true_false">True / false</option><option value="short_answer">Short answer</option><option value="essay">Essay</option><option value="matching">Matching</option></select>
  <select class="form-select" name="course_id"><option value="">Any course</option><?php foreach ($courses as $course): ?><option value="<?= (int) $course['id'] ?>"><?= e($course['title']) ?></option><?php endforeach; ?></select>
  <textarea class="form-textarea sm:col-span-2" name="question" rows="2" placeholder="Question text" required></textarea>
  <textarea class="form-textarea sm:col-span-2" name="options" rows="3" placeholder="Options, one per line. Mark correct with *"></textarea>
  <input class="form-input" name="answer" placeholder="Model answer (for written questions)">
  <input class="form-input" type="number" step="0.5" name="points" value="1" placeholder="Points">
  <button class="btn-primary sm:col-span-2"><?= icon('plus', 'h-4 w-4') ?> Save question</button>
</form></section>
<?php partial('table_filters', ['fields' => $filterFields]); ?>
<section class="card"><div class="table-wrap"><table class="table-academy"><thead><tr><th>Question</th><th>Type</th><th>Course</th><th>Points</th><th>Status</th></tr></thead><tbody>
<?php if (!$rows): ?><tr><td colspan="5" class="p-10 text-center text-slate-500">No questions yet.</td></tr><?php endif; ?>
<?php foreach ($rows as $row): ?><tr><td class="font-semibold"><?= e(truncate($row['question'], 100)) ?></td><td><?= e(str_replace('_', ' ', $row['type'])) ?></td><td><?= e($row['course_title'] ?? 'Shared') ?></td><td><?= (float) $row['points'] ?></td><td><?= status_badge($row['status']) ?></td></tr><?php endforeach; ?>
</tbody></table></div><div class="px-6 pb-5"><?php partial('pagination', ['pagination' => $pagination, 'label' => 'questions']); ?></div></section>
