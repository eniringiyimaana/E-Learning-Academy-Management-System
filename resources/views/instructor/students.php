<?php /** @var array $rows */ ?>
<div class="mb-7"><h2 class="text-2xl font-bold">Students</h2><p class="mt-1 text-sm text-slate-500">Monitor learners enrolled in your courses.</p></div>
<?php partial('table_filters', ['fields' => $filterFields]); ?>
<div class="table-wrap">
  <table class="table-academy"><thead><tr><th>Student</th><th>Course</th><th>Progress</th><th>Status</th><th>Payment</th></tr></thead><tbody>
    <?php if (!$rows): ?><tr><td colspan="5" class="p-10 text-center text-slate-500">No students enrolled in your courses yet.</td></tr><?php endif; ?>
    <?php foreach ($rows as $row): ?>
      <?php $pct = percent((int) $row['done_lessons'], (int) $row['total_lessons']); ?>
      <tr><td><p class="font-semibold"><?= e($row['student_name']) ?></p><p class="text-xs text-slate-400"><?= e($row['student_id']) ?> · <?= e($row['email']) ?></p></td><td><?= e($row['course_title']) ?></td><td><div class="progress-track w-28"><div class="progress-fill" style="width:<?= $pct ?>%"></div></div><p class="mt-1 text-xs text-slate-500"><?= $pct ?>%</p></td><td><?= status_badge($row['status']) ?></td><td><?= status_badge($row['payment_status']) ?></td></tr>
    <?php endforeach; ?>
  </tbody></table>
</div>
<?php partial('pagination', ['pagination' => $pagination, 'label' => 'students']); ?>
