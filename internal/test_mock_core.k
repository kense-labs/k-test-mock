namespace test_mock_core;

import std;

inline fn in_bounds(v: i64, lo: i64, hi: i64) -> bool {
    return v >= lo && v <= hi;
}
