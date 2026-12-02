<?php /** @var array $rows */ ?>
<div class="mb-7 flex flex-wrap items-center justify-between gap-3">
  <div><h2 class="text-2xl font-bold">Notifications</h2><p class="mt-1 text-sm text-slate-500">Everything the academy has sent to your account.</p></div>
  <form method="post" action="<?= route('notification/read-all') ?>"><?= csrf_field() ?><button class="btn-outline btn-sm"><?= icon('check', 'h-4 w-4') ?> Mark all read</button></form>
</div>
<?php partial('table_filters', ['fields' => $filterFields]); ?>
<section class="card divide-y divide-slate-100">
  <?php if (!$rows): ?><p class="p-10 text-center text-sm text-slate-500">No notifications yet.</p><?php endif; ?>
  <?php foreach ($rows as $row): ?>
    <div class="flex items-start gap-4 p-5 <?= $row['is_read'] ? '' : 'bg-brand-50/40' ?>">
      <span class="grid h-9 w-9 shrink-0 place-items-center rounded-xl bg-slate-100 text-slate-500"><?= icon($row['is_read'] ? 'check-circle' : 'bell', 'h-5 w-5') ?></span>
      <div class="min-w-0 flex-1">
        <div class="flex flex-wrap items-center gap-2"><h3 class="font-semibold"><?= e($row['title']) ?></h3><span class="chip"><?= e($row['type']) ?></span></div>
        <p class="mt-1 text-sm leading-6 text-slate-600"><?= e($row['body']) ?></p>
        <p class="mt-1 text-xs text-slate-400"><?= time_ago($row['created_at']) ?></p>
      </div>
      <?php if (!$row['is_read']): ?>
      <form method="post" action="<?= route('notifications') ?>"><?= csrf_field() ?><input type="hidden" name="id" value="<?= (int) $row['id'] ?>"><button class="btn-ghost btn-sm">Mark read</button></form>
      <?php endif; ?>
    </div>
  <?php endforeach; ?>
</section>
<div class="mt-5"><?php partial('pagination', ['pagination' => $pagination, 'label' => 'notifications']); ?></div>
