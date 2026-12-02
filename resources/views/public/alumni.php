<?php /** @var array $rows */ ?>
<section class="bg-slate-900 py-16 text-white"><div class="container-academy"><h1 class="text-3xl font-bold">Our alumni</h1><p class="mt-2 text-slate-300">Academy participants making an impact across the region.</p></div></section>
<section class="container-academy py-14"><div class="grid gap-6 sm:grid-cols-2 lg:grid-cols-3">
<?php if (!$rows): ?><p class="text-sm text-slate-500">Alumni profiles will appear here once approved.</p><?php endif; ?>
<?php foreach ($rows as $row): ?>
<article class="card p-6"><div class="flex items-center gap-3"><span class="grid h-11 w-11 place-items-center rounded-full bg-brand-100 font-bold text-brand-700"><?= initials($row['name']) ?></span><div><h3 class="font-bold"><?= e($row['name']) ?></h3><p class="text-xs text-slate-500">Class of <?= e($row['graduation_year']) ?></p></div></div><p class="mt-4 text-sm font-semibold text-slate-800"><?= e($row['job_title'] ?? '') ?> <?= $row['employer'] ? '· ' . e($row['employer']) : '' ?></p><p class="mt-2 text-sm leading-6 text-slate-600"><?= e(truncate($row['bio'], 180)) ?></p><?php if ($row['linkedin']): ?><a class="mt-4 inline-block text-xs font-semibold text-brand-700 hover:underline" href="<?= e($row['linkedin']) ?>" rel="noopener" target="_blank">Profile link →</a><?php endif; ?></article>
<?php endforeach; ?>
</div></section>
