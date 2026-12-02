<?php /** @var array $roles $permissions $granted */ ?>
<div class="mb-7"><h2 class="text-2xl font-bold">Roles &amp; permissions</h2><p class="mt-1 text-sm text-slate-500">Changes here are saved to <code>role_permissions</code> and enforced on extended modules immediately.</p></div>
<?php partial('table_filters', ['fields' => $filterFields]); ?>
<form method="post" action="<?= route('admin/permissions-save') ?>"><?= csrf_field() ?>
<div class="grid gap-5 sm:grid-cols-2 lg:grid-cols-5">
  <?php foreach ($roles as $role): ?>
    <div class="card p-5"><div class="flex items-center justify-between"><span class="grid h-10 w-10 place-items-center rounded-xl bg-brand-50 text-brand-600"><?= icon('shield', 'h-5 w-5') ?></span><span class="chip"><?= count($granted[$role['id']] ?? []) ?></span></div><h3 class="mt-3 font-bold"><?= e($role['name']) ?></h3><p class="text-xs text-slate-400"><?= e($role['slug']) ?></p></div>
  <?php endforeach; ?>
</div>
<section class="card mt-7">
  <div class="border-b border-slate-100 px-6 py-4"><h3 class="font-bold">Permission matrix</h3></div>
  <div class="table-wrap rounded-none border-0"><table class="table-academy"><thead><tr><th>Permission</th><th>Module</th><?php foreach ($roles as $role): ?><th class="text-center"><?= e($role['slug']) ?></th><?php endforeach; ?></tr></thead><tbody>
    <?php foreach ($permissions as $permission): ?>
      <tr><td class="font-semibold"><?= e($permission['name']) ?></td><td class="text-slate-500"><?= e($permission['module']) ?></td><?php foreach ($roles as $role): ?><td class="relative text-center"><input type="checkbox" name="perm[<?= (int) $role['id'] ?>][<?= (int) $permission['id'] ?>]" value="1" <?= isset($granted[$role['id']][$permission['id']]) ? 'checked' : '' ?>> <span class="sr-only"><?= e($role['slug']) ?> <?= e($permission['slug']) ?></span></td><?php endforeach; ?></tr>
    <?php endforeach; ?>
  </tbody></table></div>
  <div class="flex items-center justify-between px-6 pb-5 pt-5"><div><?php partial('pagination', ['pagination' => $pagination, 'label' => 'permissions']); ?></div><button class="btn-primary"><?= icon('check', 'h-4 w-4') ?> Save permissions</button></div>
</section>
</form>
