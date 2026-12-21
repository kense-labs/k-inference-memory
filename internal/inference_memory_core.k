namespace inference_memory_core;

import std;

inline fn kv_bytes(layers: i64, kv_dim: i64, seq_len: i64, batch: i64, dtype_bytes: i64) -> i64 {
    return 2 * layers * kv_dim * seq_len * batch * dtype_bytes;
}
