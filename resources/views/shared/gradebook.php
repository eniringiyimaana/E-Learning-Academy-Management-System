<?php /** @var array $rows @var array $enrollments */ ?>
<div class="mb-7"><h2 class="text-2xl font-bold">Gradebook</h2><p class="mt-1 text-sm text-slate-500">Weighted scores from exams, assignments, quizzes and manual entries.</p></div>
<?php if (role_is('instructor', 'admin', 'super_admin')): ?>
<section class="card mb-7 p-6">
  <h3 class="font-bold">Add a manual grade</h3>
  <form method="post" action="<?= route('instructor/gradebook-save') ?>" class="mt-4 grid gap-4 sm:grid-cols-5">
    <?= csrf_field() ?>
    <select class="form-select sm:col-span-2" name="enrollment_id" required><option value="">Choose enrollment…</option><?php foreach ($enrollments as $en): ?><option value="<?= (int) $en['id'] ?>"><?= e($en['student_name'] . ' — ' . $en['course_title']) ?></option><?php endforeach; ?></select>
    <input class="form-input" name="title" placeholder="Assessment title" required>
    <input class="form-input" type="number" step="0.01" name="score" placeholder="Score" required>
    <input class="form-input" type="number" step="0.01" name="max_score" value="100" required>
    <button class="btn-primary sm:col-span-5"><?= icon('plus', 'h-4 w-4') ?> Record grade</button>
  </form>
</section>
<?php endif; ?>
<?php partial('table_filters', ['fields' => $filterFields]); ?>
<section class="card">
  <div class="table-wrap"><table class="table-academy">
    <thead><tr><th>Student</th><th>Course</th><th>Components</th><th>Weighted score</th><th>Grade</th><?php if (role_is('student')): ?><th></th><?php endif; ?></tr></thead>
    <tbody>
      <?php if (!$rows): ?><tr><td colspan="6" class="p-10 text-center text-slate-500">No records found.</td></tr><?php endif; ?>
      <?php foreach ($rows as $row): ?>
        <tr>
          <td class="font-semibold"><?= e($row['student_name'] ?? 'You') ?></td>
          <td><?= e($row['course_title']) ?></td>
          <td class="text-xs text-slate-500"><?= $row['items'] ? count($row['items']) . ' graded items' : 'No graded items yet' ?></td>
          <td><?= (float) $row['score_percent'] ?>%</td>
          <td><span class="chip"><?= e($row['letter']) ?></span></td>
          <?php if (role_is('student')): ?><td><a class="btn-ghost btn-sm" href="<?= route('student/transcript') ?>">Transcript</a></td><?php endif; ?>
        </tr>
      <?php endforeach; ?>
    </tbody>
  </table></div>
  <div class="px-6 pb-5"><?php partial('pagination', ['pagination' => $pagination, 'label' => 'gradebook']); ?></div>
</section>
