namespace business_refund;

import std;
import .internal.business_refund_core;

struct RefundLedger {
    paid_total:     i64     = 0,
    refunded_total: i64     = 0,
    count:          i64     = 0,
    refund_ids:     i64[16] = [0; 16],
}

struct RefundOutcome {
    ok:                   bool = false,
    rc:                   i64  = 0,
    remaining_refundable: i64  = 0,
}

inline fn refund_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_refund_id_or_amount"; }
    if rc == 2 { return "duplicate_refund_id"; }
    return "refund_exceeds_paid_amount";
}

inline fn allocate_refund(state: RefundLedger&, refund_id: i64, amount: i64) -> RefundOutcome {
    if refund_id <= 0 || amount <= 0 || state.count >= 16 {
        return RefundOutcome { ok: false, rc: 1, remaining_refundable: state.paid_total - state.refunded_total };
    }
    if business_refund_core::has_ref(state.refund_ids[..], state.count, refund_id) {
        return RefundOutcome { ok: false, rc: 2, remaining_refundable: state.paid_total - state.refunded_total };
    }
    if state.refunded_total + amount > state.paid_total {
        return RefundOutcome { ok: false, rc: 3, remaining_refundable: state.paid_total - state.refunded_total };
    }
    state.refund_ids[state.count & 15] = refund_id;
    state.count += 1;
    state.refunded_total += amount;
    return RefundOutcome { ok: true, rc: 0, remaining_refundable: state.paid_total - state.refunded_total };
}
