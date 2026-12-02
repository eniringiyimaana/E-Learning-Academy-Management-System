<?php /** @var array $rows */ ?>
<div class="mb-7"><h2 class="text-2xl font-bold">Quizzes</h2><p class="mt-1 text-sm text-slate-500">Short checks for the courses you are taking.</p></div>
<?php partial('table_filters', ['fields' => $filterFields]); ?>
<section class="card"><div class="table-wrap"><table class="table-academy"><thead><tr><th>Quiz</th><th>Course</th><th>Attempts</th><th>Best score</th><th>Due</th><th></th></tr></thead><tbody>
<?php if (!$rows): ?><tr><td colspan="6" class="p-10 text-center text-slate-500">No quizzes available.</td></tr><?php endif; ?>
<?php foreach ($rows as $row): ?>
  <?php $best = $row['best_score'] ?? null; $max = (float) ($row['max_score'] ?? 0); ?>
  <tr>
    <td class="font-semibold"><?= e($row['title']) ?></td>
    <td><?= e($row['course_title']) ?></td>
    <td><?= (int) $row['my_attempts'] ?> / <?= (int) $row['max_attempts'] ?></td>
    <td><?= $best !== null ? (float) $best . ' / ' . $max : '—' ?></td>
    <td><?= date_fmt($row['due_date'], true) ?></td>
    <td class="text-right"><a class="btn-primary btn-sm" href="<?= route('student/quiz', ['id' => $row['id']]) ?>"><?= (int) $row['my_attempts'] > 0 ? 'Continue' : 'Start' ?></a></td>
  </tr>
<?php endforeach; ?>
</tbody></table></div><div class="px-6 pb-5"><?php partial('pagination', ['pagination' => $pagination, 'label' => 'quizzes']); ?></div></section>
