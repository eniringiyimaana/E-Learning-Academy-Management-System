<?php /** @var array $rows $courses */ ?>
<div class="mb-7 flex flex-col gap-3 sm:flex-row sm:items-center sm:justify-between"><div><h2 class="text-2xl font-bold">Course Modules</h2><p class="mt-1 text-sm text-slate-500">Organise lessons into structured modules.</p></div><button class="btn-primary" data-modal-open="module-modal"><?= icon('plus', 'h-4 w-4') ?> Add module</button></div>
<?php partial('table_filters', ['fields' => $filterFields]); ?>
<div class="table-wrap">
  <table class="table-academy"><thead><tr><th>Module</th><th>Course</th><th>Lessons</th><th>Order</th></tr></thead><tbody>
    <?php if (!$rows): ?><tr><td colspan="4" class="p-10 text-center text-slate-500">No modules yet. Add one to get started.</td></tr><?php endif; ?>
    <?php foreach ($rows as $row): ?>
      <tr><td class="font-semibold"><?= e($row['title']) ?><p class="text-xs font-normal text-slate-500"><?= e(truncate($row['description'], 90)) ?></p></td><td><?= e($row['course_title']) ?></td><td><?= (int) $row['lesson_count'] ?></td><td><?= (int) $row['sort_order'] ?></td></tr>
    <?php endforeach; ?>
  </tbody></table>
</div>
<?php partial('pagination', ['pagination' => $pagination, 'label' => 'modules']); ?>

<div id="module-modal" data-modal class="fixed inset-0 z-[90] hidden flex items-center justify-center bg-slate-900/50 p-4">
  <div class="card w-full max-w-lg p-6">
    <div class="flex items-center justify-between"><h3 class="text-lg font-bold">Add / Edit Module</h3><button class="btn-ghost btn-sm" data-modal-close><?= icon('x', 'h-4 w-4') ?></button></div>
    <form method="post" action="<?= route('instructor/module-save') ?>" class="mt-5 space-y-4"><?= csrf_field() ?>
      <input type="hidden" name="id" value="0">
      <div><label class="form-label" for="course_id">Course</label><select class="form-select" id="course_id" name="course_id" required><?php foreach ($courses as $course): ?><option value="<?= (int) $course['id'] ?>"><?= e($course['title']) ?></option><?php endforeach; ?></select></div>
      <div><label class="form-label" for="title">Module title</label><input class="form-input" id="title" name="title" required></div>
      <div><label class="form-label" for="description">Description</label><textarea class="form-textarea" id="description" name="description"></textarea></div>
      <div><label class="form-label" for="sort_order">Sort order</label><input class="form-input" type="number" id="sort_order" name="sort_order" value="0"></div>
      <button class="btn-primary" type="submit">Save module</button>
    </form>
  </div>
</div>
