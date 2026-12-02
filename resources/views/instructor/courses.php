<?php /** @var array $rows $categories */ ?>
<div class="mb-7 flex flex-col gap-3 sm:flex-row sm:items-center sm:justify-between"><div><h2 class="text-2xl font-bold">My Courses</h2><p class="mt-1 text-sm text-slate-500">Create and manage the courses you teach.</p></div><a href="<?= route('instructor/course-form') ?>" class="btn-primary"><?= icon('plus', 'h-4 w-4') ?> New course</a></div>
<?php partial('table_filters', ['fields' => $filterFields]); ?>
<div class="table-wrap">
  <table class="table-academy" id="course-table">
    <thead><tr><th>Course</th><th>Category</th><th>Content</th><th>Students</th><th>Status</th><th class="text-right">Actions</th></tr></thead>
    <tbody>
      <?php if (!$rows): ?><tr><td colspan="6" class="p-10 text-center text-slate-500">No courses assigned to you yet.</td></tr><?php endif; ?>
      <?php foreach ($rows as $row): ?>
        <tr>
          <td><p class="font-semibold"><?= e($row['title']) ?></p><p class="font-mono text-xs text-slate-400"><?= e($row['code']) ?></p></td>
          <td class="text-slate-500"><?= e($row['category_name']) ?></td>
          <td class="text-slate-500"><?= (int) $row['module_count'] ?> modules · <?= (int) $row['lesson_count'] ?> lessons</td>
          <td><?= (int) $row['students'] ?></td>
          <td><?= status_badge($row['status']) ?></td>
          <td class="text-right">
            <div class="flex justify-end gap-1">
              <a href="<?= route('instructor/course-form&id=' . $row['id']) ?>" class="btn-ghost btn-sm" title="Edit"><?= icon('edit', 'h-4 w-4') ?></a>
              <a href="<?= route('instructor/modules') ?>" class="btn-ghost btn-sm" title="Modules"><?= icon('layer', 'h-4 w-4') ?></a>
              <a href="<?= route('instructor/lessons') ?>" class="btn-ghost btn-sm" title="Lessons"><?= icon('video', 'h-4 w-4') ?></a>
            </div>
          </td>
        </tr>
      <?php endforeach; ?>
    </tbody>
  </table>
</div>
<?php partial('pagination', ['pagination' => $pagination, 'label' => 'courses']); ?>
