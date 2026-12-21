namespace test_mock;

import std;
import .internal.test_mock_core;

struct MockCheck {
    ok:        bool = false,
    rc:        i64  = 0,
    satisfied: bool = false,
    delta:     i64  = 0,
}

inline fn mock_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_call_expectation"; }
    if rc == 2 { return "call_count_mismatch"; }
    return "unknown_error";
}

inline fn expect_call(min_calls: i64, max_calls: i64, actual: i64) -> MockCheck {
    if min_calls < 0 || max_calls < min_calls || actual < 0 {
        return MockCheck { ok: false, rc: 1, .. };
    }
    let satisfied = actual >= min_calls && actual <= max_calls;
    if !satisfied {
        let d = if actual < min_calls { actual - min_calls } else { actual - max_calls };
        return MockCheck { ok: false, rc: 2, satisfied: false, delta: d };
    }
    let _ = test_mock_core::in_bounds(actual, min_calls, max_calls);
    return MockCheck { ok: true, rc: 0, satisfied: true, delta: 0 };
}
