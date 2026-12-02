<?php /** @var array $rows */ ?>
<div class="mb-7"><h2 class="text-2xl font-bold">Assignments</h2><p class="mt-1 text-sm text-slate-500">Submit your work and track instructor feedback.</p></div>
<?php partial('table_filters', ['fields' => $filterFields]); ?>
<div class="table-wrap">
  <table class="table-academy" id="assignment-table">
    <thead><tr><th>Assignment</th><th>Course</th><th>Due date</th><th>Status</th><th>Score</th><th class="text-right">Action</th></tr></thead>
    <tbody>
      <?php if (!$rows): ?><tr><td colspan="6" class="p-10 text-center text-slate-500">No assignments for your courses yet.</td></tr><?php endif; ?>
      <?php foreach ($rows as $row): ?>
        <?php $late = $row['due_date'] && strtotime($row['due_date']) < time() && !$row['submission_status']; ?>
        <tr>
          <td><p class="font-semibold text-slate-900"><?= e($row['title']) ?></p><p class="text-xs text-slate-500">Max <?= e($row['max_score']) ?> marks</p></td>
          <td class="text-slate-600"><?= e($row['course_title']) ?></td>
          <td class="text-slate-600"><?= e(date_fmt($row['due_date'])) ?><?= $late ? '<span class="ml-1 text-xs font-semibold text-rose-600">Overdue</span>' : '' ?></td>
          <td><?= $row['submission_status'] ? status_badge($row['submission_status']) : '<span class="text-xs text-slate-400">Not submitted</span>' ?></td>
          <td class="font-semibold"><?= $row['score'] !== null ? e($row['score']) . '/' . e($row['max_score']) : '—' ?></td>
          <td class="text-right"><a href="<?= route('student/assignment&id=' . $row['id']) ?>" class="btn-outline btn-sm"><?= $row['submission_status'] ? 'View' : 'Submit' ?></a></td>
        </tr>
      <?php endforeach; ?>
    </tbody>
  </table>
</div>
<?php partial('pagination', ['pagination' => $pagination, 'label' => 'assignments']); ?>
