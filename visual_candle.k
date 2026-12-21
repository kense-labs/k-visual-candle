namespace visual_candle;

import std;
import .internal.visual_candle_core;

struct CandleGeom {
    ok:         bool = false,
    rc:         i64  = 0,
    bullish:    bool = false,
    body_h:     i64  = 0,
    upper_wick: i64  = 0,
    lower_wick: i64  = 0,
}

inline fn candle_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_ohlc_envelope"; }
    return "unknown_error";
}

inline fn draw_candle(open: i64, high: i64, low: i64, close: i64) -> CandleGeom {
    let hi_body = visual_candle_core::max_i64(open, close);
    let lo_body = visual_candle_core::min_i64(open, close);
    if high < hi_body || low > lo_body {
        return CandleGeom { ok: false, rc: 1, .. };
    }
    return CandleGeom {
        ok:         true,
        rc:         0,
        bullish:    close >= open,
        body_h:     hi_body - lo_body,
        upper_wick: high - hi_body,
        lower_wick: lo_body - low,
    };
}
