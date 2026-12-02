<?php /** @var array $rows $columns $types $type $from $to $courses */ ?>
<div class="mb-7"><h2 class="text-2xl font-bold">Reports &amp; Analytics</h2><p class="mt-1 text-sm text-slate-500">Generate and download institutional reports.</p></div>
<form method="get" action="<?= url('index.php') ?>" class="card grid gap-4 p-6 sm:grid-cols-2 lg:grid-cols-6">
  <input type="hidden" name="r" value="admin/reports">
  <div class="lg:col-span-2"><label class="form-label" for="type">Report type</label><select class="form-select" id="type" name="type"><?php foreach ($types as $key => $label): ?><option value="<?= $key ?>" <?= $type === $key ? 'selected' : '' ?>><?= e($label) ?></option><?php endforeach; ?></select></div>
  <div class="lg:col-span-2"><label class="form-label" for="q">Search records</label><input class="form-input" id="q" name="q" value="<?= e(query_value('q')) ?>" placeholder="Name, course, reference…"></div>
  <div><label class="form-label" for="from">From</label><input class="form-input" type="date" id="from" name="from" value="<?= e($from) ?>"></div>
  <div><label class="form-label" for="to">To</label><input class="form-input" type="date" id="to" name="to" value="<?= e($to) ?>"></div>
  <div><label class="form-label" for="course_id">Course</label><select class="form-select" id="course_id" name="course_id"><option value="0">All courses</option><?php foreach ($courses as $course): ?><option value="<?= (int) $course['id'] ?>" <?= (int) $courseId === (int) $course['id'] ? 'selected' : '' ?>><?= e($course['title']) ?></option><?php endforeach; ?></select></div>
  <div><label class="form-label" for="status">Status</label><input class="form-input" id="status" name="status" value="<?= e($status) ?>" placeholder="e.g. active"></div>
  <div class="flex flex-wrap items-end gap-2 lg:col-span-6"><button class="btn-primary" type="submit"><?= icon('filter', 'h-4 w-4') ?> Generate report</button><?php
    $exportFilters = ['type' => $type, 'from' => $from, 'to' => $to, 'course_id' => (int) $courseId, 'status' => $status, 'q' => query_value('q')];
    $downloadQuery = http_build_query(['r' => 'admin/report-download'] + $exportFilters);
    $previewQuery = http_build_query(['r' => 'admin/report-preview'] + $exportFilters);
  ?><a class="btn-outline" href="<?= e(url('index.php?') . $previewQuery) ?>"><?= icon('eye', 'h-4 w-4') ?> Preview online</a><a class="btn-outline" href="<?= e(url('index.php?') . $downloadQuery . '&format=csv') ?>"><?= icon('download', 'h-4 w-4') ?> Download CSV</a><a class="btn-outline" href="<?= e(url('index.php?') . $downloadQuery . '&format=pdf') ?>"><?= icon('print', 'h-4 w-4') ?> Download PDF</a></div>
</form>

<section class="card mt-7">
  <div class="border-b border-slate-100 px-6 py-4"><h3 class="font-bold"><?= e($types[$type] ?? 'Report') ?> — <?= (int) $pagination['total'] ?> record(s)</h3></div>
  <div class="table-wrap rounded-none border-0">
    <table class="table-academy"><thead><tr><?php foreach ($columns as $label): ?><th><?= e($label) ?></th><?php endforeach; ?></tr></thead><tbody>
      <?php if (!$rows): ?><tr><td colspan="<?= count($columns) ?>" class="p-10 text-center text-slate-500">No records for the selected filters.</td></tr><?php endif; ?>
      <?php foreach ($rows as $row): ?><tr><?php foreach ($columns as $key => $label): ?><td><?= e(truncate((string) ($row[$key] ?? '—'), 60)) ?></td><?php endforeach; ?></tr><?php endforeach; ?>
    </tbody></table>
  </div>
  <div class="px-6 pb-5"><?php partial('pagination', ['pagination' => $pagination, 'label' => 'report rows']); ?></div>
</section>
