import std;
import business_refund from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let rids:  const i64[2] = [1, 2];
    let amts:  const i64[4] = [0, 300, 600, 700];
    let prevs: const i64[2] = [200, 500];
    for ri in 0..2 {
        for ai in 0..4 {
            for pi in 0..2 {
                var rf = business_refund::RefundLedger { paid_total: 1000, refunded_total: prevs[pi], count: 1, .. };
                rf.refund_ids[0] = 1;
                let exp = rids[ri] != 1 && amts[ai] > 0 && prevs[pi] + amts[ai] <= 1000;
                let r = business_refund::allocate_refund(rf, rids[ri], amts[ai]);
                let post = if exp {
                    r.rc == 0 && rf.refunded_total == prevs[pi] + amts[ai] && rf.refunded_total <= 1000
                } else {
                    r.rc > 0 && rf.refunded_total == prevs[pi]
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
