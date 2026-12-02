<?php /** @var array $rows */ ?>
<div class="mb-7"><h2 class="text-2xl font-bold">Messages</h2><p class="mt-1 text-sm text-slate-500">Overview of internal communication across the Academy.</p></div>
<?php partial('table_filters', ['fields' => $filterFields]); ?>
<div class="table-wrap">
  <table class="table-academy"><thead><tr><th>From</th><th>To</th><th>Subject</th><th>File</th><th>Read</th><th>Date</th><th class="text-right">Thread</th></tr></thead><tbody>
    <?php if (!$rows): ?><tr><td colspan="7" class="p-10 text-center text-slate-500">No messages.</td></tr><?php endif; ?>
    <?php foreach ($rows as $row): ?>
      <tr><td class="font-semibold"><?= e($row['sender_name']) ?></td><td><?= e($row['receiver_name']) ?></td><td><p class="text-sm"><?= e(App\Services\MessageThreads::displaySubject((string) $row['subject'])) ?></p><p class="text-xs text-slate-400"><?= e(truncate($row['body'], 80)) ?></p></td><td><?php if (!empty($row['attachment'])): ?><a class="inline-flex items-center gap-1 text-xs font-semibold text-brand-700 hover:underline" href="<?= e(route('message/download&id=' . (int) $row['id'])) ?>"><?= icon('clip', 'h-4 w-4') ?> Download</a><?php else: ?><span class="text-slate-400">—</span><?php endif; ?></td><td><?= $row['is_read'] ? 'Yes' : 'No' ?></td><td class="text-xs text-slate-500"><?= e(date_fmt($row['created_at'], true)) ?></td><td class="text-right"><?php if (!empty($row['thread_id'])): ?><a class="btn-outline btn-sm" href="<?= e(route('admin/message-thread&id=' . (int) $row['thread_id'])) ?>">View</a><?php else: ?><span class="text-slate-400">—</span><?php endif; ?></td></tr>
    <?php endforeach; ?>
  </tbody></table>
</div>
<?php partial('pagination', ['pagination' => $pagination, 'label' => 'messages']); ?>
