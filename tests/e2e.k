import std;
import business_refund from "..";

fn main() {
    var rf = business_refund::RefundLedger { paid_total: 1000, refunded_total: 400, .. };
    let r = business_refund::allocate_refund(rf, 1, 500);
    assert(r.ok && r.remaining_refundable == 100 && rf.refunded_total == 900);

    let over = business_refund::allocate_refund(rf, 2, 200);
    assert(!over.ok && over.rc == 3 && rf.refunded_total == 900);
    assert(business_refund::refund_diagnostic(over.rc) == "refund_exceeds_paid_amount");
    print("E2E OK");
}
