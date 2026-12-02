<?php /** @var array $rows $courses $edit */ ?>
<div class="mb-7"><h2 class="text-2xl font-bold">Announcements</h2><p class="mt-1 text-sm text-slate-500">Publish news to students, instructors or everyone.</p></div>
<?php partial('table_filters', ['fields' => $filterFields, 'hidden' => $edit ? ['edit' => (int) $edit['id']] : []]); ?>
<div class="grid gap-6 xl:grid-cols-[1fr_380px]">
  <div>
    <div class="table-wrap">
      <table class="table-academy"><thead><tr><th>Title</th><th>Author</th><th>Audience</th><th>Published</th><th class="text-right">Action</th></tr></thead><tbody>
        <?php if (!$rows): ?><tr><td colspan="5" class="p-10 text-center text-slate-500">No announcements yet.</td></tr><?php endif; ?>
        <?php foreach ($rows as $row): ?>
          <tr><td><p class="font-semibold"><?= e($row['title']) ?></p><p class="text-xs text-slate-400"><?= e(truncate($row['content'], 80)) ?></p></td><td><?= e($row['author_name']) ?></td><td><span class="chip"><?= e($row['audience']) ?></span></td><td><?= e(date_fmt($row['published_at'] ?: $row['created_at'])) ?></td><td class="text-right"><a href="<?= route('admin/announcements&edit=' . $row['id']) ?>" class="btn-outline btn-sm">Edit</a></td></tr>
        <?php endforeach; ?>
      </tbody></table>
    </div>
    <?php partial('pagination', ['pagination' => $pagination, 'label' => 'announcements']); ?>
  </div>
  <aside class="card h-fit p-6">
    <h3 class="font-bold"><?= $edit ? 'Edit Announcement' : 'New Announcement' ?></h3>
    <form method="post" class="mt-5 space-y-4"><?= csrf_field() ?><input type="hidden" name="id" value="<?= (int) ($edit['id'] ?? 0) ?>">
      <div><label class="form-label" for="title">Title</label><input class="form-input" id="title" name="title" value="<?= e($edit['title'] ?? '') ?>" required></div>
      <div><label class="form-label" for="content">Content</label><textarea class="form-textarea" id="content" name="content" rows="6" required><?= e($edit['content'] ?? '') ?></textarea></div>
      <div><label class="form-label" for="course_id">Course (optional)</label><select class="form-select" id="course_id" name="course_id"><option value="0">General announcement</option><?php foreach ($courses as $course): ?><option value="<?= (int) $course['id'] ?>" <?= (int) ($edit['course_id'] ?? 0) === (int) $course['id'] ? 'selected' : '' ?>><?= e($course['title']) ?></option><?php endforeach; ?></select></div>
      <div class="grid grid-cols-2 gap-3">
        <div><label class="form-label" for="audience">Audience</label><select class="form-select" id="audience" name="audience"><?php foreach (['all', 'students', 'instructors'] as $a): ?><option value="<?= $a ?>" <?= ($edit['audience'] ?? 'all') === $a ? 'selected' : '' ?>><?= e(ucfirst($a)) ?></option><?php endforeach; ?></select></div>
        <div><label class="form-label" for="type">Type</label><select class="form-select" id="type" name="type"><?php foreach (['general', 'course', 'system'] as $t): ?><option value="<?= $t ?>" <?= ($edit['type'] ?? 'general') === $t ? 'selected' : '' ?>><?= e(ucfirst($t)) ?></option><?php endforeach; ?></select></div>
      </div>
      <button class="btn-primary btn-block" type="submit"><?= icon('send', 'h-4 w-4') ?> <?= $edit ? 'Update' : 'Publish' ?></button>
      <?php if ($edit): ?><a href="<?= route('admin/announcements') ?>" class="btn-ghost btn-block">Cancel edit</a><?php endif; ?>
    </form>
  </aside>
</div>
