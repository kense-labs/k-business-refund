import std;
import business_refund from "..";

fn main() {
    var rf = business_refund::RefundLedger { paid_total: 1000, refunded_total: 400, .. };
    let r = business_refund::allocate_refund(rf, 1, 500);
    assert(r.ok && r.remaining_refundable == 100 && rf.refunded_total == 900);

    let over = business_refund::allocate_refund(rf, 2, 200);
    assert(!over.ok && over.rc == 3 && rf.refunded_total == 900);
    assert(business_refund::refund_diagnostic(over.rc) == "refund_exceeds_paid_amount");

    let b1 = business_refund::allocate_refund(rf, 0, 10);
    assert(!b1.ok && b1.rc == 1);
    let b2 = business_refund::allocate_refund(rf, 1, 10);
    assert(!b2.ok && b2.rc == 2);
    assert(business_refund::refund_diagnostic(0) == "ok");
    assert(business_refund::refund_diagnostic(1) == "invalid_refund_id_or_amount");
    assert(business_refund::refund_diagnostic(2) == "duplicate_refund_id");
    print("E2E OK");
}
