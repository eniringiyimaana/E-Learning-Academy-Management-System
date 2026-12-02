<?php /** @var array $rows */ ?>
<div class="mb-7"><h2 class="text-2xl font-bold">Exam integrity events</h2><p class="mt-1 text-sm text-slate-500">Tab changes, fullscreen exits and paste attempts during examinations.</p></div>
<?php partial('table_filters', ['fields' => $filterFields]); ?>
<section class="card">
  <div class="table-wrap"><table class="table-academy"><thead><tr><th>Student</th><th>Examination</th><th>Event</th><th>Detail</th><th>Time</th></tr></thead><tbody>
    <?php if (!$rows): ?><tr><td colspan="5" class="p-10 text-center text-slate-500">No integrity events recorded.</td></tr><?php endif; ?>
    <?php foreach ($rows as $row): ?><tr><td class="font-semibold"><?= e($row['student_name']) ?></td><td><?= e($row['exam_title']) ?></td><td><span class="chip"><?= e(str_replace('_', ' ', $row['event_type'])) ?></span></td><td class="text-xs text-slate-500"><?= e($row['detail']) ?></td><td><?= date_fmt($row['created_at'], true) ?></td></tr><?php endforeach; ?>
  </tbody></table></div>
  <div class="px-6 pb-5"><?php partial('pagination', ['pagination' => $pagination, 'label' => 'events']); ?></div>
</section>
