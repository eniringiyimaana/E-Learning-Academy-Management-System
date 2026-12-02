<?php /** @var array $rows $courses */ ?>
<div class="mb-7 flex flex-col gap-3 sm:flex-row sm:items-center sm:justify-between"><div><h2 class="text-2xl font-bold">Assignments</h2><p class="mt-1 text-sm text-slate-500">Create coursework and review student submissions.</p></div><a href="<?= route('instructor/assignment-form') ?>" class="btn-primary"><?= icon('plus', 'h-4 w-4') ?> New assignment</a></div>
<?php partial('table_filters', ['fields' => $filterFields]); ?>
<div class="table-wrap">
  <table class="table-academy"><thead><tr><th>Assignment</th><th>Course</th><th>Due date</th><th>Submissions</th><th>Status</th><th class="text-right">Action</th></tr></thead><tbody>
    <?php if (!$rows): ?><tr><td colspan="6" class="p-10 text-center text-slate-500">No assignments created.</td></tr><?php endif; ?>
    <?php foreach ($rows as $row): ?>
      <tr><td class="font-semibold"><?= e($row['title']) ?><p class="text-xs font-normal text-slate-400">Max <?= e($row['max_score']) ?> marks</p></td><td><?= e($row['course_title']) ?></td><td><?= e(date_fmt($row['due_date'])) ?></td><td><?= (int) $row['submissions'] ?> (<?= (int) $row['ungraded'] ?> to grade)</td><td><?= status_badge($row['status']) ?></td><td class="text-right"><a href="<?= route('instructor/assignment-form&id=' . $row['id']) ?>" class="btn-outline btn-sm">Edit</a></td></tr>
    <?php endforeach; ?>
  </tbody></table>
</div>
<?php partial('pagination', ['pagination' => $pagination, 'label' => 'assignments']); ?>
