import std;
import visual_candle from "..";

fn main() {
    let r = visual_candle::draw_candle(100, 120, 95, 115);
    assert(r.ok && r.bullish && r.body_h == 15 && r.upper_wick == 5 && r.lower_wick == 5);

    let bad = visual_candle::draw_candle(100, 110, 95, 115);
    assert(!bad.ok && bad.rc == 1);
    assert(visual_candle::candle_diagnostic(bad.rc) == "invalid_ohlc_envelope");

    let bear = visual_candle::draw_candle(115, 120, 90, 100);
    assert(bear.ok && !bear.bullish && bear.body_h == 15);
    assert(visual_candle::candle_diagnostic(0) == "ok");
    assert(visual_candle::candle_diagnostic(1) == "invalid_ohlc_envelope");
    assert(visual_candle::candle_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
