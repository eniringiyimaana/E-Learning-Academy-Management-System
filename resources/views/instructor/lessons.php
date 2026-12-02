<?php /** @var array $rows $courses */ ?>
<div class="mb-7 flex flex-col gap-3 sm:flex-row sm:items-center sm:justify-between"><div><h2 class="text-2xl font-bold">Lessons</h2><p class="mt-1 text-sm text-slate-500">Build your course content.</p></div><a href="<?= route('instructor/lesson-form') ?>" class="btn-primary"><?= icon('plus', 'h-4 w-4') ?> New lesson</a></div>
<?php partial('table_filters', ['fields' => $filterFields]); ?>
<div class="table-wrap">
  <table class="table-academy"><thead><tr><th>Lesson</th><th>Course / Module</th><th>Duration</th><th>Status</th><th class="text-right">Action</th></tr></thead><tbody>
    <?php if (!$rows): ?><tr><td colspan="5" class="p-10 text-center text-slate-500">No lessons found.</td></tr><?php endif; ?>
    <?php foreach ($rows as $row): ?>
      <tr><td><p class="font-semibold"><?= e($row['title']) ?></p><p class="text-xs text-slate-400"><?= e(truncate($row['description'], 80)) ?></p></td><td><p class="text-xs text-slate-600"><?= e($row['course_title']) ?></p><p class="text-xs text-slate-400"><?= e($row['module_title']) ?></p></td><td><?= duration_text((int) $row['duration_minutes']) ?></td><td><?= status_badge($row['status']) ?></td><td class="text-right"><a href="<?= route('instructor/lesson-form&id=' . $row['id']) ?>" class="btn-outline btn-sm">Edit</a></td></tr>
    <?php endforeach; ?>
  </tbody></table>
</div>
<?php partial('pagination', ['pagination' => $pagination, 'label' => 'lessons']); ?>
