<?php /** @var array $rows */ ?>
<div class="mb-7"><h2 class="text-2xl font-bold">Activity Logs</h2><p class="mt-1 text-sm text-slate-500">Audit trail of significant actions across the platform.</p></div>
<?php partial('table_filters', ['fields' => $filterFields]); ?>
<div class="table-wrap">
  <table class="table-academy"><thead><tr><th>When</th><th>User</th><th>Action</th><th>Module</th><th>Description</th><th>Severity</th><th>IP</th></tr></thead><tbody>
    <?php if (!$rows): ?><tr><td colspan="7" class="p-10 text-center text-slate-500">No log entries found.</td></tr><?php endif; ?>
    <?php foreach ($rows as $row): ?>
      <tr><td class="text-xs text-slate-500"><?= e(date_fmt($row['created_at'], true)) ?></td><td class="font-semibold"><?= e($row['user_name'] ?: 'System') ?></td><td><span class="chip"><?= e($row['action']) ?></span></td><td><?= e($row['module']) ?></td><td class="text-slate-500"><?= e(truncate($row['description'], 70)) ?></td><td><?= status_badge($row['severity'] === 'error' ? 'rejected' : ($row['severity'] === 'warning' ? 'pending' : 'active')) ?></td><td class="font-mono text-xs text-slate-400"><?= e($row['ip_address']) ?></td></tr>
    <?php endforeach; ?>
  </tbody></table>
</div>
<?php partial('pagination', ['pagination' => $pagination, 'label' => 'log entries']); ?>
