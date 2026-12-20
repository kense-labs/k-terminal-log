import std;
import terminal_log from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for cap_i in 0..2 {
        for st in 0..3 {
            for lvl in 0..5 {
                for ml in 0..2 {
                    let cap = if cap_i == 0 { 0 } else { 2 };
                    var lr = terminal_log::LogRing { cap: cap, stored: st, evicted: 0, matched: 0, min_level: ml + 1 };
                    let exp = cap > 0 && lvl >= 0 && lvl <= 3;
                    let r = terminal_log::append_line(lr, lvl);
                    let post = if exp {
                        r.rc == 0 && r.evicted == (st >= cap) && r.stored == (if st >= cap { st } else { st + 1 }) && r.visible == (lvl >= ml + 1)
                    } else {
                        r.rc == 1 && lr.stored == st
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
