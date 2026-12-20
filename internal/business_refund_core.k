namespace business_refund_core;

import std;

fn has_ref(ids: const i64[:], n: i64, rid: i64) -> bool {
    for i in 0..n {
        if ids[i] == rid { return true; }
    }
    return false;
}
