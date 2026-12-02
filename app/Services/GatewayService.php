<?php
namespace App\Services;

use App\Core\DB;

/**
 * Online payment gateway adapter.
 *
 * - sandbox: fully functional offline checkout for demos and local installs.
 * - stripe:  Stripe Checkout via REST, with signed webhook verification.
 * Manual proof payments remain untouched in StudentController.
 */
final class GatewayService
{
    public static function provider(): string
    {
        $provider = setting('gateway_provider', (string) config('app.payments.provider', 'sandbox'));
        return in_array($provider, ['sandbox', 'stripe'], true) ? $provider : 'sandbox';
    }

    public static function isLive(): bool
    {
        return self::provider() === 'stripe' && setting('stripe_secret_key', (string) config('app.payments.stripe.secret_key', '')) !== '';
    }

    /** @return array{valid:bool, code:string, discount:float, reason?:string} */
    public static function coupon(string $code, int $courseId, float $amount): array
    {
        $code = strtoupper(trim($code));
        if ($code === '') { return ['valid' => true, 'code' => '', 'discount' => 0.0]; }
        $coupon = DB::one('SELECT * FROM coupons WHERE code=? LIMIT 1', [$code]);
        if (!$coupon || $coupon['status'] !== 'active') {
            return ['valid' => false, 'code' => $code, 'discount' => 0.0, 'reason' => 'Coupon code is not active.'];
        }
        if ($coupon['course_id'] && (int) $coupon['course_id'] !== $courseId) {
            return ['valid' => false, 'code' => $code, 'discount' => 0.0, 'reason' => 'Coupon does not apply to this course.'];
        }
        if ($coupon['starts_at'] && strtotime($coupon['starts_at']) > time()) {
            return ['valid' => false, 'code' => $code, 'discount' => 0.0, 'reason' => 'Coupon is not active yet.'];
        }
        if ($coupon['expires_at'] && strtotime($coupon['expires_at']) < time()) {
            return ['valid' => false, 'code' => $code, 'discount' => 0.0, 'reason' => 'Coupon has expired.'];
        }
        if ($coupon['max_uses'] !== null && (int) $coupon['used_count'] >= (int) $coupon['max_uses']) {
            return ['valid' => false, 'code' => $code, 'discount' => 0.0, 'reason' => 'Coupon has reached its usage limit.'];
        }
        $discount = $coupon['type'] === 'percent'
            ? round($amount * (float) $coupon['value'] / 100, 2)
            : min((float) $coupon['value'], $amount);
        return ['valid' => true, 'code' => $code, 'discount' => max(0, $discount)];
    }

    public static function consumeCoupon(string $code): void
    {
        if ($code === '') { return; }
        DB::query('UPDATE coupons SET used_count=used_count+1 WHERE code=?', [$code]);
    }

    /** Create a Stripe Checkout session and return its hosted URL. */
    public static function stripeCheckout(array $payment, array $course): string
    {
        $key = setting('stripe_secret_key', (string) config('app.payments.stripe.secret_key', ''));
        if ($key === '') { throw new \RuntimeException('Stripe secret key is not configured.'); }
        $currency = strtolower((string) config('app.payments.currency', 'UGX'));
        $success = url('index.php?r=payment/gateway/success&payment_id=' . (int) $payment['id']);
        $cancel  = url('index.php?r=student/payments');
        $body = http_build_query([
            'mode' => 'payment',
            'success_url' => $success,
            'cancel_url' => $cancel,
            'client_reference_id' => (string) $payment['id'],
            'payment_intent_data[metadata][payment_id]' => (string) $payment['id'],
            'line_items[0][quantity]' => 1,
            'line_items[0][price_data][currency]' => $currency,
            'line_items[0][price_data][unit_amount]' => (int) round((float) $payment['amount'] * 100),
            'line_items[0][price_data][product_data][name]' => $course['title'] ?? 'Course payment',
        ]);
        $ch = curl_init('https://api.stripe.com/v1/checkout/sessions');
        curl_setopt_array($ch, [
            CURLOPT_POST => true,
            CURLOPT_POSTFIELDS => $body,
            CURLOPT_HTTPHEADER => ['Authorization: Bearer ' . $key, 'Content-Type: application/x-www-form-urlencoded'],
            CURLOPT_RETURNTRANSFER => true,
            CURLOPT_TIMEOUT => 20,
            CURLOPT_SSL_VERIFYPEER => true,
        ]);
        $response = curl_exec($ch);
        $status = curl_getinfo($ch, CURLINFO_HTTP_CODE);
        $error = curl_error($ch);
        curl_close($ch);
        if ($error !== '' || $status < 200 || $status >= 300 || !is_string($response)) {
            throw new \RuntimeException('Gateway checkout could not be started. ' . ($error ?: 'HTTP ' . $status));
        }
        $data = json_decode($response, true);
        if (empty($data['url'])) { throw new \RuntimeException('Gateway did not return a checkout URL.'); }
        return (string) $data['url'];
    }

    public static function verifyStripeWebhook(string $payload, string $signature): ?array
    {
        $secret = setting('stripe_webhook_secret', (string) config('app.payments.stripe.webhook_secret', ''));
        if ($secret === '' || $signature === '') { return null; }
        $parts = [];
        foreach (explode(',', $signature) as $part) {
            [$k, $v] = array_pad(explode('=', trim($part), 2), 2, '');
            $parts[$k] = $v;
        }
        $timestamp = $parts['t'] ?? '';
        if ($timestamp === '' || abs(time() - (int) $timestamp) > 300) { return null; }
        $expected = hash_hmac('sha256', $timestamp . '.' . $payload, $secret);
        if (!hash_equals($expected, $parts['v1'] ?? '')) { return null; }
        $event = json_decode($payload, true);
        return is_array($event) ? $event : null;
    }
}
