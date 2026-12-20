import std;
import inference_memory from "..";

fn main() {
    let r = inference_memory::estimate_bytes(1000, 4, 64, 128, 1, 2, 200000);
    assert(r.ok && r.weight_bytes == 2000 && r.kv_bytes == 131072 && r.total_bytes == 133072 && r.fits_budget);

    let bad = inference_memory::estimate_bytes(1000, 4, 64, 128, 1, 3, 200000);
    assert(!bad.ok && bad.rc == 1);
    assert(inference_memory::memory_diagnostic(bad.rc) == "unsupported dtype byte width (expect 1, 2, or 4)");
    print("E2E OK");
}
