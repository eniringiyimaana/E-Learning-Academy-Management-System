<?php /** @var array $settings @var array $events */ $provider = $settings['gateway_provider'] ?? config('payments.provider', 'sandbox'); ?>
<div class="mb-7"><h2 class="text-2xl font-bold">Payment gateways</h2><p class="mt-1 text-sm text-slate-500">Manual proof payments stay active. Online checkout uses the provider below.</p></div>
<section class="card mb-7 p-6"><form method="post" action="<?= route('admin/gateway-save') ?>" class="grid gap-5 sm:grid-cols-2"><?= csrf_field() ?>
<div><label class="form-label">Online provider</label><select class="form-select" name="gateway_provider"><option value="sandbox" <?= $provider === 'sandbox' ? 'selected' : '' ?>>Sandbox (offline demo)</option><option value="stripe" <?= $provider === 'stripe' ? 'selected' : '' ?>>Stripe Checkout</option></select></div>
<div><label class="form-label">Currency</label><input class="form-input" value="<?= e(config('payments.currency', 'UGX')) ?>" disabled></div>
<div><label class="form-label">Stripe secret key</label><input class="form-input" type="password" name="stripe_secret_key" value="<?= e($settings['stripe_secret_key'] ?? '') ?>" placeholder="sk_test_…"></div>
<div><label class="form-label">Stripe webhook secret</label><input class="form-input" type="password" name="stripe_webhook_secret" value="<?= e($settings['stripe_webhook_secret'] ?? '') ?>" placeholder="whsec_…"></div>
<div class="sm:col-span-2"><p class="text-xs text-slate-500">Webhook endpoint: <code><?= e(url('index.php?r=payment/gateway/webhook')) ?></code>. Keep secrets out of source control; they are stored in academy_settings.</p></div>
<div class="sm:col-span-2"><button class="btn-primary"><?= icon('check', 'h-4 w-4') ?> Save gateway settings</button></div></form></section>
<section class="card"><div class="px-6 py-4"><h3 class="font-bold">Recent gateway events</h3></div><div class="table-wrap"><table class="table-academy"><thead><tr><th>Event</th><th>Type</th><th>Status</th><th>Received</th></tr></thead><tbody>
<?php if (!$events): ?><tr><td colspan="4" class="p-8 text-center text-slate-500">No webhook events yet.</td></tr><?php endif; ?>
<?php foreach ($events as $event): ?><tr><td class="font-mono text-xs"><?= e($event['event_id']) ?></td><td><?= e($event['event_type']) ?></td><td><?= status_badge($event['status']) ?></td><td><?= time_ago($event['created_at']) ?></td></tr><?php endforeach; ?>
</tbody></table></div></section>
