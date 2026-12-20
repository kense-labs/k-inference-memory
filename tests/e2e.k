import std;
import inference_memory from "..";

fn main() {
    let r = inference_memory::estimate_bytes(1000, 4, 64, 128, 1, 2, 200000);
    assert(r.ok && r.weight_bytes == 2000 && r.kv_bytes == 131072 && r.total_bytes == 133072 && r.fits_budget);

    let bad = inference_memory::estimate_bytes(1000, 4, 64, 128, 1, 3, 200000);
    assert(!bad.ok && bad.rc == 1);
    assert(inference_memory::memory_diagnostic(bad.rc) == "unsupported dtype byte width (expect 1, 2, or 4)");

    let b2 = inference_memory::estimate_bytes(0, 4, 64, 128, 1, 2, 200000);
    assert(!b2.ok && b2.rc == 2);
    assert(inference_memory::memory_diagnostic(0) == "ok");
    assert(inference_memory::memory_diagnostic(2) == "invalid model parameter or sequence dimensions");
    print("E2E OK");
}
