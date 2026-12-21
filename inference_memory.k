namespace inference_memory;

import std;
import .internal.inference_memory_core;

struct MemEstimate {
    ok:           bool = false,
    rc:           i64  = 0,
    weight_bytes: i64  = 0,
    kv_bytes:     i64  = 0,
    total_bytes:  i64  = 0,
    fits_budget:  bool = false,
}

inline fn memory_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unsupported dtype byte width (expect 1, 2, or 4)"; }
    return "invalid model parameter or sequence dimensions";
}

inline fn estimate_bytes(params: i64, layers: i64, kv_dim: i64, seq_len: i64, batch: i64, dtype_bytes: i64, budget_bytes: i64) -> MemEstimate {
    if !(dtype_bytes == 1 || dtype_bytes == 2 || dtype_bytes == 4) {
        return MemEstimate { ok: false, rc: 1, .. };
    }
    if params < 1 || layers < 1 || kv_dim < 1 || seq_len < 1 || batch < 1 || budget_bytes < 1 {
        return MemEstimate { ok: false, rc: 2, .. };
    }
    let wb = params * dtype_bytes;
    let kb = inference_memory_core::kv_bytes(layers, kv_dim, seq_len, batch, dtype_bytes);
    let tot = wb + kb;
    return MemEstimate {
        ok:           true,
        rc:           0,
        weight_bytes: wb,
        kv_bytes:     kb,
        total_bytes:  tot,
        fits_budget:  tot <= budget_bytes,
    };
}
