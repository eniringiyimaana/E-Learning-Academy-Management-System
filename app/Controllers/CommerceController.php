<?php
namespace App\Controllers;

use App\Core\Controller;
use App\Core\DB;
use App\Core\TableQuery;
use App\Services\GatewayService;
use App\Services\PaymentService;

final class CommerceController extends Controller
{
    private function ownedEnrollment(int $enrollmentId): ?array
    {
        return DB::one(
            'SELECT e.*, c.title AS course_title, c.price FROM enrollments e JOIN courses c ON c.id=e.course_id
             WHERE e.id=? AND e.student_id=?',
            [$enrollmentId, auth()->id()]
        );
    }

    private function ownedPayment(int $paymentId): ?array
    {
        return DB::one('SELECT * FROM payments WHERE id=? AND student_id=?', [$paymentId, auth()->id()]);
    }

    public function checkout(): void
    {
        if (is_post()) { $this->csrfOrFail(); }
        $enrollmentId = $this->int('enrollment_id');
        $enrollment = $this->ownedEnrollment($enrollmentId);
        if (!$enrollment) { abort(403, 'Enrollment not found.'); }
        if ($enrollment['payment_status'] === 'verified') {
            flash('success', 'This course is already paid for.');
            $this->go('student/payments');
        }
        $courseId = (int) $enrollment['course_id'];
        $price = (float) $enrollment['price'];
        $coupon = GatewayService::coupon((string) ($_POST['coupon'] ?? $_GET['coupon'] ?? ''), $courseId, $price);
        if (!$coupon['valid']) {
            flash('error', $coupon['reason'] ?? 'Invalid coupon.');
            $this->go('student/payments');
        }
        $amount = max(0, round($price - $coupon['discount'], 2));
        if (DB::scalar('SELECT COUNT(*) FROM payments WHERE enrollment_id=? AND gateway<>"manual" AND status="pending"', [$enrollmentId])) {
            flash('warning', 'An online payment is already awaiting confirmation. Continue from your payments page.');
            $this->go('student/payments');
        }
        try {
            $reference = 'GW-' . date('Ymd') . '-' . strtoupper(str_random(8));
            $paymentId = (int) DB::insert(
                'INSERT INTO payments (student_id,enrollment_id,course_id,reference_number,amount,method,gateway,gateway_order_id,currency,
                    coupon_code,discount_amount,payer_name,payer_phone,status,created_at,updated_at)
                 VALUES (?,?,?,?,?,"card",?,?,?,?,?,?,?,"pending",NOW(),NOW())',
                [auth()->id(), $enrollmentId, $courseId, $reference, $amount, GatewayService::provider(), 'ORD-' . strtoupper(str_random(10)),
                 config('app.payments.currency', 'UGX'), $coupon['code'], $coupon['discount'],
                 user()['first_name'] . ' ' . user()['last_name'], user()['phone']]
            );
            DB::query(
                'INSERT INTO payment_transactions (payment_id,gateway,event_type,status,amount,created_at,updated_at)
                 VALUES (?,?,"checkout_created","pending",?,NOW(),NOW())',
                [$paymentId, GatewayService::provider(), $amount]
            );
        } catch (\Throwable $e) {
            flash('error', 'Could not start checkout. ' . (config('app.debug') ? $e->getMessage() : ''));
            $this->go('student/payments');
        }
        if ($amount <= 0) {
            GatewayService::consumeCoupon($coupon['code']);
            PaymentService::activate($paymentId, GatewayService::provider(), $reference);
            flash('success', 'Coupon covered the full amount. Course access is active.');
            $this->go('payment/gateway/success&payment_id=' . $paymentId);
        }
        if (GatewayService::isLive()) {
            try {
                $payment = DB::one('SELECT * FROM payments WHERE id=?', [$paymentId]);
                $url = GatewayService::stripeCheckout($payment, ['title' => $enrollment['course_title']]);
                redirect($url, false);
            } catch (\Throwable $e) {
                flash('error', 'Gateway is unavailable. ' . (config('app.debug') ? $e->getMessage() : 'Please try the manual payment method.'));
                $this->go('student/payments');
            }
        }
        $payment = DB::one('SELECT * FROM payments WHERE id=?', [$paymentId]);
        $installments = DB::all('SELECT * FROM payment_installments WHERE payment_id=? ORDER BY sequence', [$paymentId]);
        $this->render('payment/checkout', [
            'title' => 'Secure checkout', 'active' => 'student/payments',
            'payment' => $payment, 'course' => ['title' => $enrollment['course_title']],
            'installments' => $installments,
        ], 'dashboard');
    }

    public function sandboxPay(): void
    {
        $this->csrfOrFail();
        $paymentId = $this->int('payment_id');
        $payment = $this->ownedPayment($paymentId);
        if (!$payment || $payment['status'] === 'verified') { abort(403); }
        $last4 = preg_replace('/\D/', '', (string) ($_POST['card_number'] ?? ''));
        $last4 = substr($last4 ?: '4242', -4);
        $installmentId = $this->int('installment_id');
        if ($installmentId > 0) {
            $installment = DB::one('SELECT * FROM payment_installments WHERE id=? AND payment_id=? AND status="pending"', [$installmentId, $paymentId]);
            if (!$installment) { flash('error', 'Installment not found.'); $this->go('student/payments'); }
            DB::query('UPDATE payment_installments SET status="paid", reference_number=?, paid_at=NOW() WHERE id=?', ['GW-' . str_random(6), $installmentId]);
            DB::query(
                'INSERT INTO payment_transactions (payment_id,gateway,gateway_reference,event_type,payload,status,amount,processed_at,created_at,updated_at)
                 VALUES (?,"sandbox",?,"installment_paid",?,"verified",?,NOW(),NOW(),NOW())',
                [$paymentId, 'CARD-' . $last4, json_encode(['installment_id' => $installmentId]), $installment['amount']]
            );
            $remaining = (int) DB::scalar('SELECT COUNT(*) FROM payment_installments WHERE payment_id=? AND status="pending"', [$paymentId]);
            if ($remaining === 0) { PaymentService::activate($paymentId, 'sandbox', 'CARD-' . $last4); }
            flash('success', $remaining === 0 ? 'Final installment paid. Course access is active.' : 'Installment paid successfully.');
        } else {
            GatewayService::consumeCoupon((string) $payment['coupon_code']);
            if (!PaymentService::activate($paymentId, 'sandbox', 'CARD-' . $last4)) {
                flash('error', 'Payment could not be confirmed.');
                $this->go('student/payments');
            }
            DB::query('UPDATE payments SET method="card" WHERE id=?', [$paymentId]);
            flash('success', 'Payment completed. Course access is active.');
        }
        $this->go('payment/gateway/success&payment_id=' . $paymentId);
    }

    public function success(): void
    {
        $paymentId = $this->int('payment_id');
        $payment = $this->ownedPayment($paymentId);
        if (!$payment) { abort(403); }
        $course = DB::one('SELECT title FROM courses WHERE id=?', [$payment['course_id']]);
        $this->render('payment/success', [
            'title' => 'Payment received', 'active' => 'student/payments',
            'payment' => $payment, 'course' => $course,
        ], 'dashboard');
    }

    public function receipt(): void
    {
        $paymentId = $this->int('payment_id');
        $payment = $this->ownedPayment($paymentId);
        if (!$payment) { abort(403); }
        $this->render('payment/receipt', [
            'title' => 'Payment receipt', 'active' => 'student/payments',
            'payment' => $payment, 'student' => user(),
        ], 'preview');
    }

    public function webhook(): void
    {
        $payload = (string) file_get_contents('php://input');
        $signature = (string) ($_SERVER['HTTP_STRIPE_SIGNATURE'] ?? '');
        $event = GatewayService::verifyStripeWebhook($payload, $signature);
        if (!$event) { $this->json(['received' => false], 400); }
        $eventId = (string) ($event['id'] ?? '');
        $type = (string) ($event['type'] ?? 'unknown');
        DB::query(
            'INSERT IGNORE INTO gateway_webhook_events (gateway,event_id,event_type,payload,status,created_at) VALUES ("stripe",?,?,?,"received",NOW())',
            [$eventId, $type, $payload]
        );
        $object = $event['data']['object'] ?? [];
        $paymentId = (int) ($object['client_reference_id'] ?? 0);
        if ($paymentId <= 0) {
            $paymentId = (int) DB::scalar('SELECT payment_id FROM payment_transactions WHERE gateway_reference=? LIMIT 1', [$object['payment_intent'] ?? '']);
        }
        if ($type === 'checkout.session.completed' && $paymentId > 0) {
            PaymentService::activate($paymentId, 'stripe', (string) ($object['payment_intent'] ?? $eventId));
            DB::query('UPDATE gateway_webhook_events SET status="processed" WHERE gateway="stripe" AND event_id=?', [$eventId]);
        } elseif (str_contains($type, 'refund') && $paymentId > 0) {
            PaymentService::refund($paymentId, 'Refunded by payment gateway.');
            DB::query('UPDATE gateway_webhook_events SET status="processed" WHERE gateway="stripe" AND event_id=?', [$eventId]);
        } else {
            DB::query('UPDATE gateway_webhook_events SET status="ignored" WHERE gateway="stripe" AND event_id=?', [$eventId]);
        }
        $this->json(['received' => true]);
    }

    public function refund(): void
    {
        $this->csrfOrFail();
        $paymentId = $this->int('id');
        $reason = trim((string) ($_POST['reason'] ?? 'Refund approved by administrator.'));
        flash(PaymentService::refund($paymentId, $reason) ? 'success' : 'error', 'Refund processed.');
        $this->go('admin/entity&entity=payments');
    }

    public function adminGateway(): void
    {
        $settings = [];
        foreach (DB::all('SELECT `key`, value FROM academy_settings WHERE `group`="payments"') as $row) {
            $settings[$row['key']] = $row['value'];
        }
        $events = DB::all('SELECT * FROM gateway_webhook_events ORDER BY id DESC LIMIT 20');
        $this->render('admin/gateway', [
            'title' => 'Payment gateways', 'active' => 'admin/gateway',
            'settings' => $settings, 'events' => $events,
        ], 'dashboard');
    }

    public function gatewaySave(): void
    {
        $this->csrfOrFail();
        foreach (['gateway_provider' => 'sandbox', 'stripe_secret_key' => '', 'stripe_webhook_secret' => ''] as $key => $default) {
            $value = trim((string) ($_POST[$key] ?? $default));
            DB::query(
                'INSERT INTO academy_settings (`key`,value,`group`,type,label,created_at,updated_at)
                 VALUES (?,?, "payments","text",?,NOW(),NOW())
                 ON DUPLICATE KEY UPDATE value=VALUES(value), updated_at=NOW()',
                [$key, $value, ucwords(str_replace('_', ' ', $key))]
            );
        }
        log_activity('update', 'payments', 'Payment gateway settings updated', 'warning');
        flash('success', 'Gateway settings saved.');
        $this->go('admin/gateway');
    }

    public function coupons(): void
    {
        [$sql, $params] = TableQuery::where(
            'SELECT co.*, c.title AS course_title FROM coupons co LEFT JOIN courses c ON c.id=co.course_id ORDER BY co.id DESC',
            [],
            ['co.code', 'c.title']
        );
        $pagination = TableQuery::paginate($sql, $params);
        $courses = DB::all('SELECT id, title FROM courses ORDER BY title');
        $this->render('admin/coupons', [
            'title' => 'Coupons', 'active' => 'admin/coupons',
            'rows' => $pagination['rows'], 'pagination' => $pagination, 'courses' => $courses,
            'filterFields' => [['name' => 'q', 'label' => 'Search', 'type' => 'text', 'placeholder' => 'Code or course…']],
        ], 'dashboard');
    }

    public function couponSave(): void
    {
        $this->csrfOrFail();
        $code = strtoupper(trim((string) ($_POST['code'] ?? '')));
        if ($code === '') { flash('error', 'Coupon code is required.'); $this->go('admin/coupons'); }
        $id = $this->int('id');
        $fields = [
            'code' => $code,
            'type' => in_array($_POST['type'] ?? '', ['percent', 'fixed'], true) ? $_POST['type'] : 'percent',
            'value' => max(0, (float) ($_POST['value'] ?? 0)),
            'course_id' => $this->int('course_id') ?: null,
            'max_uses' => $this->int('max_uses') ?: null,
            'expires_at' => !empty($_POST['expires_at']) ? date('Y-m-d H:i:s', strtotime($_POST['expires_at'])) : null,
            'status' => !empty($_POST['status']) ? 'active' : 'disabled',
        ];
        if ($id) {
            $sets = implode(',', array_map(fn ($k) => "`$k`=?", array_keys($fields)));
            DB::query("UPDATE coupons SET $sets WHERE id=?", array_merge(array_values($fields), [$id]));
        } else {
            $cols = implode(',', array_map(fn ($k) => "`$k`", array_keys($fields)));
            $marks = implode(',', array_fill(0, count($fields), '?'));
            DB::query("INSERT INTO coupons ($cols,created_at) VALUES ($marks,NOW())", array_values($fields));
        }
        flash('success', 'Coupon saved.');
        $this->go('admin/coupons');
    }

    public function installments(): void
    {
        [$sql, $params] = TableQuery::where(
            'SELECT pi.*, p.reference_number, CONCAT(u.first_name," ",u.last_name) AS student_name
             FROM payment_installments pi JOIN payments p ON p.id=pi.payment_id
             JOIN users u ON u.id=p.student_id ORDER BY pi.id DESC',
            [],
            ['p.reference_number', 'u.first_name', 'u.last_name']
        );
        $pagination = TableQuery::paginate($sql, $params);
        $payments = DB::all('SELECT p.id, p.reference_number, CONCAT(u.first_name," ",u.last_name) AS student_name FROM payments p JOIN users u ON u.id=p.student_id WHERE p.status="pending" ORDER BY p.id DESC LIMIT 200');
        $this->render('admin/installments', [
            'title' => 'Installment plans', 'active' => 'admin/installments',
            'rows' => $pagination['rows'], 'pagination' => $pagination, 'payments' => $payments,
            'filterFields' => [['name' => 'q', 'label' => 'Search', 'type' => 'text', 'placeholder' => 'Reference or student…']],
        ], 'dashboard');
    }

    public function installmentSave(): void
    {
        $this->csrfOrFail();
        $paymentId = $this->int('payment_id');
        $sequence = max(1, $this->int('sequence', 1));
        if ($paymentId <= 0) { flash('error', 'Choose a payment.'); $this->go('admin/installments'); }
        DB::query(
            'INSERT INTO payment_installments (payment_id,sequence,amount,due_date,status,created_at)
             VALUES (?,?,?,?,"pending",NOW()) ON DUPLICATE KEY UPDATE amount=VALUES(amount), due_date=VALUES(due_date)',
            [$paymentId, $sequence, max(0, (float) ($_POST['amount'] ?? 0)), !empty($_POST['due_date']) ? (string) $_POST['due_date'] : null]
        );
        flash('success', 'Installment saved. Students can pay it from checkout.');
        $this->go('admin/installments');
    }
}
