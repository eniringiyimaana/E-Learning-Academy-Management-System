<?php
namespace App\Services;

use App\Core\DB;

/**
 * Shared payment activation used by both manual verification and online gateways.
 */
final class PaymentService
{
    public static function activate(int $paymentId, string $gateway = 'manual', string $gatewayReference = ''): bool
    {
        $payment = DB::one('SELECT * FROM payments WHERE id=?', [$paymentId]);
        if (!$payment) { return false; }
        if ($payment['status'] === 'verified') { return true; }

        try {
            DB::begin();
            $receipt = $payment['receipt_number'] ?: ('RCP-' . date('Y') . '-' . str_pad((string) $paymentId, 5, '0', STR_PAD_LEFT));
            DB::query(
                'UPDATE payments SET status="verified", gateway=?, verified_by=NULL, verified_at=NOW(), paid_at=NOW(),
                 receipt_number=?, updated_at=NOW() WHERE id=?',
                [$gateway, $receipt, $paymentId]
            );
            if ($payment['enrollment_id']) {
                DB::query(
                    'UPDATE enrollments SET payment_status="verified", status="active", approved_at=NOW(), approved_by=NULL, updated_at=NOW()
                     WHERE id=?',
                    [$payment['enrollment_id']]
                );
            }
            DB::query(
                'INSERT INTO payment_transactions (payment_id,gateway,gateway_reference,event_type,status,amount,processed_at,created_at,updated_at)
                 VALUES (?,?,?,"payment_completed","verified",?,NOW(),NOW(),NOW())',
                [$paymentId, $gateway, $gatewayReference, $payment['amount']]
            );
            DB::query('UPDATE payment_installments SET status="paid", paid_at=NOW() WHERE payment_id=? AND status="pending"', [$paymentId]);
            DB::commit();
        } catch (\Throwable $e) {
            DB::rollback();
            return false;
        }

        notify_user(
            (int) $payment['student_id'],
            'Payment confirmed',
            'Your payment ' . $payment['reference_number'] . ' has been confirmed. Course access is active.',
            'payment',
            'student/payments'
        );
        log_activity('verify', 'payments', 'Payment ' . $payment['reference_number'] . ' confirmed via ' . $gateway);
        return true;
    }

    public static function refund(int $paymentId, string $reason = ''): bool
    {
        $payment = DB::one('SELECT * FROM payments WHERE id=?', [$paymentId]);
        if (!$payment || $payment['status'] === 'refunded') { return false; }
        try {
            DB::begin();
            DB::query('UPDATE payments SET status="refunded", rejection_reason=?, updated_at=NOW() WHERE id=?', [$reason, $paymentId]);
            if ($payment['enrollment_id']) {
                DB::query('UPDATE enrollments SET payment_status="refunded", status="pending", updated_at=NOW() WHERE id=?', [$payment['enrollment_id']]);
            }
            DB::query('UPDATE payment_installments SET status="refunded" WHERE payment_id=?', [$paymentId]);
            DB::query(
                'INSERT INTO payment_transactions (payment_id,gateway,event_type,status,amount,processed_at,created_at,updated_at)
                 VALUES (?,?,"refund","refunded",?,NOW(),NOW(),NOW())',
                [$paymentId, $payment['gateway'] ?: 'manual', $payment['amount']]
            );
            DB::commit();
        } catch (\Throwable $e) {
            DB::rollback();
            return false;
        }
        notify_user((int) $payment['student_id'], 'Payment refunded', 'Your payment ' . $payment['reference_number'] . ' was refunded. ' . $reason, 'payment', 'student/payments');
        log_activity('refund', 'payments', 'Payment ' . $payment['reference_number'] . ' refunded', 'warning');
        return true;
    }
}
