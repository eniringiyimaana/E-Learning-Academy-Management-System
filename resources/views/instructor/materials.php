<?php /** @var array $rows $lessons */ ?>
<div class="mb-7"><h2 class="text-2xl font-bold">Learning Materials</h2><p class="mt-1 text-sm text-slate-500">Upload PDFs, presentations, audio and other resources.</p></div>
<?php partial('table_filters', ['fields' => $filterFields]); ?>
<div class="grid gap-6 xl:grid-cols-[1fr_360px]">
  <div>
    <div class="table-wrap">
      <table class="table-academy"><thead><tr><th>Material</th><th>Lesson / Course</th><th>Type</th><th>Size</th></tr></thead><tbody>
        <?php if (!$rows): ?><tr><td colspan="4" class="p-10 text-center text-slate-500">No materials uploaded.</td></tr><?php endif; ?>
        <?php foreach ($rows as $row): ?>
          <tr><td class="font-semibold"><?= e($row['title']) ?></td><td><p class="text-xs"><?= e($row['lesson_title']) ?></p><p class="text-xs text-slate-400"><?= e($row['course_title']) ?></p></td><td><span class="chip"><?= e(strtoupper($row['type'])) ?></span></td><td class="text-xs text-slate-500"><?= $row['file_size'] ? round((int) $row['file_size'] / 1024) . ' KB' : '—' ?></td></tr>
        <?php endforeach; ?>
      </tbody></table>
    </div>
    <?php partial('pagination', ['pagination' => $pagination, 'label' => 'materials']); ?>
  </div>
  <aside class="card h-fit p-6">
    <h3 class="font-bold">Add material</h3>
    <form method="post" action="<?= route('instructor/material-upload') ?>" enctype="multipart/form-data" class="mt-5 space-y-4"><?= csrf_field() ?>
      <div><label class="form-label" for="lesson_id">Lesson</label><select class="form-select" id="lesson_id" name="lesson_id" required><?php foreach ($lessons as $lesson): ?><option value="<?= (int) $lesson['id'] ?>"><?= e($lesson['course_title']) ?> — <?= e($lesson['title']) ?></option><?php endforeach; ?></select></div>
      <div><label class="form-label" for="title">Title</label><input class="form-input" id="title" name="title" required></div>
      <div><label class="form-label" for="type">Type</label><select class="form-select" id="type" name="type"><?php foreach (['pdf', 'ppt', 'document', 'audio', 'video', 'link'] as $type): ?><option value="<?= $type ?>"><?= e(ucfirst($type)) ?></option><?php endforeach; ?></select></div>
      <div><label class="form-label" for="file">File</label><input class="form-input" type="file" id="file" name="file"></div>
      <div><label class="form-label" for="external_url">External URL (optional)</label><input class="form-input" id="external_url" name="external_url"></div>
      <div><label class="form-label" for="sort_order">Sort order</label><input class="form-input" type="number" id="sort_order" name="sort_order" value="0"></div>
      <div><label class="flex items-center gap-2 text-sm"><input type="checkbox" name="downloadable" value="1" checked class="h-4 w-4 accent-brand-600"> Downloadable</label></div>
      <button class="btn-primary btn-block" type="submit"><?= icon('upload', 'h-4 w-4') ?> Upload material</button>
    </form>
  </aside>
</div>
