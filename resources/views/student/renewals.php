<?php /** @var array $rows @var array $certificates */ ?>
<div class="mb-7"><h2 class="text-2xl font-bold">Certificate renewal</h2><p class="mt-1 text-sm text-slate-500">Ask the registry to extend an expiring certificate.</p></div>
<section class="card mb-7 p-6"><h3 class="font-bold">Request renewal</h3><form method="post" action="<?= route('student/renewal-request') ?>" class="mt-4 grid gap-4"><?= csrf_field() ?>
<select class="form-select" name="certificate_id" required><option value="">Choose certificate…</option><?php foreach ($certificates as $cert): ?><option value="<?= (int) $cert['id'] ?>"><?= e($cert['course_title']) ?> · <?= e($cert['certificate_number']) ?></option><?php endforeach; ?></select>
<textarea class="form-textarea" name="reason" rows="3" placeholder="Reason for renewal" required></textarea><button class="btn-primary">Submit request</button></form></section>
<section class="card"><div class="table-wrap"><table class="table-academy"><thead><tr><th>Certificate</th><th>Course</th><th>Reason</th><th>Status</th><th>Date</th></tr></thead><tbody>
<?php if (!$rows): ?><tr><td colspan="5" class="p-10 text-center text-slate-500">No renewal requests.</td></tr><?php endif; ?>
<?php foreach ($rows as $row): ?><tr><td class="font-semibold"><?= e($row['certificate_number']) ?></td><td><?= e($row['course_title']) ?></td><td class="text-xs text-slate-500"><?= e(truncate($row['reason'], 80)) ?></td><td><?= status_badge($row['status']) ?></td><td><?= date_fmt($row['created_at']) ?></td></tr><?php endforeach; ?>
</tbody></table></div></section>
