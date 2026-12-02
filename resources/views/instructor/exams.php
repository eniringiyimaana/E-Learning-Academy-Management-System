<?php /** @var array $rows $courses */ ?>
<div class="mb-7 flex flex-col gap-3 sm:flex-row sm:items-center sm:justify-between"><div><h2 class="text-2xl font-bold">Examinations</h2><p class="mt-1 text-sm text-slate-500">Configure timed assessments and manage questions.</p></div><a href="<?= route('instructor/exam-form') ?>" class="btn-primary"><?= icon('plus', 'h-4 w-4') ?> New examination</a></div>
<?php partial('table_filters', ['fields' => $filterFields]); ?>
<div class="table-wrap">
  <table class="table-academy"><thead><tr><th>Examination</th><th>Course</th><th>Duration</th><th>Questions</th><th>Status</th><th class="text-right">Action</th></tr></thead><tbody>
    <?php if (!$rows): ?><tr><td colspan="6" class="p-10 text-center text-slate-500">No examinations created.</td></tr><?php endif; ?>
    <?php foreach ($rows as $row): ?>
      <tr><td class="font-semibold"><?= e($row['title']) ?><p class="text-xs font-normal text-slate-400">Pass mark <?= e($row['pass_score']) ?></p></td><td><?= e($row['course_title']) ?></td><td><?= (int) $row['duration_minutes'] ?> min</td><td><?= (int) $row['question_count'] ?></td><td><?= status_badge($row['status']) ?></td><td class="text-right"><a href="<?= route('instructor/questions&exam=' . $row['id']) ?>" class="btn-outline btn-sm">Questions</a> <a href="<?= route('instructor/exam-form&id=' . $row['id']) ?>" class="btn-ghost btn-sm"><?= icon('edit', 'h-4 w-4') ?></a></td></tr>
    <?php endforeach; ?>
  </tbody></table>
</div>
<?php partial('pagination', ['pagination' => $pagination, 'label' => 'examinations']); ?>
