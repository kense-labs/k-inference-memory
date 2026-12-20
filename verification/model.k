import std;
import inference_memory from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let dts = [1, 2, 3, 4];
    for di in 0..4 {
        let dt = dts[di];
        for seq in 0..3 {
            let res = inference_memory::estimate_bytes(100, 2, 8, seq, 1, dt, 1000);
            let expected = (dt == 1 || dt == 2 || dt == 4) && seq >= 1;
            let post = if expected {
                res.rc == 0 && res.total_bytes == res.weight_bytes + res.kv_bytes && res.total_bytes == (100 + 32 * seq) * dt
            } else {
                res.rc > 0
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
