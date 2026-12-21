namespace business_refund_core;

import std;

inline fn has_ref(ids: const i64[:], n: i64, rid: i64) -> bool {
    let lim = if n < ids.len { n } else { ids.len };
    for i in 0..lim {
        if ids[i] == rid { return true; }
    }
    return false;
}
