import std;
import test_mock from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for lo in 0..3 {
        for hi in 0..4 {
            for act in 0..4 {
                let valid = hi >= lo;
                let exp = valid && act >= lo && act <= hi;
                let r = test_mock::expect_call(lo, hi, act);
                let post = if exp {
                    r.rc == 0 && r.satisfied && r.delta == 0
                } else {
                    r.rc > 0 && !r.satisfied
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
