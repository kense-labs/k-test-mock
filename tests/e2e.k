import std;
import test_mock from "..";

fn main() {
    let r = test_mock::expect_call(1, 3, 2);
    assert(r.ok && r.satisfied && r.delta == 0);

    let hi = test_mock::expect_call(1, 2, 4);
    assert(!hi.ok && hi.rc == 2 && hi.delta == 2);
    assert(test_mock::mock_diagnostic(hi.rc) == "call_count_mismatch");

    let bad = test_mock::expect_call(3, 1, 2);
    assert(!bad.ok && bad.rc == 1);
    assert(test_mock::mock_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
