import std;
import visual_candle from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for o_i in 0..2 {
        for c_i in 0..2 {
            for h_i in 0..3 {
                for l_i in 0..2 {
                    let op = if o_i == 0 { 10 } else { 20 };
                    let cl = if c_i == 0 { 10 } else { 20 };
                    let hi = if h_i == 0 { 15 } else if h_i == 1 { 20 } else { 30 };
                    let lo = if l_i == 0 { 5 } else { 15 };
                    let hb = if op > cl { op } else { cl };
                    let lb = if op < cl { op } else { cl };
                    let exp = hi >= hb && lo <= lb;
                    let r = visual_candle::draw_candle(op, hi, lo, cl);
                    let post = if exp {
                        r.rc == 0 && r.bullish == (cl >= op) && r.body_h == hb - lb && (r.upper_wick + r.body_h + r.lower_wick) == (hi - lo)
                    } else {
                        r.rc == 1 && r.body_h == 0
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
