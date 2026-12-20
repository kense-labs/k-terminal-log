import std;
import terminal_log from "..";

fn main() {
    var lr = terminal_log::LogRing { cap: 2, stored: 0, evicted: 0, matched: 0, min_level: 2 };
    let r1 = terminal_log::append_line(lr, 1);
    let r2 = terminal_log::append_line(lr, 3);
    assert(r1.ok && !r1.visible && r2.ok && r2.visible && lr.stored == 2 && lr.matched == 1);

    let r3 = terminal_log::append_line(lr, 2);
    assert(r3.ok && r3.evicted && lr.stored == 2 && lr.evicted == 1);

    let bad = terminal_log::append_line(lr, 9);
    assert(!bad.ok && bad.rc == 1);
    assert(terminal_log::log_diagnostic(bad.rc) == "invalid_log_ring_or_level");
    assert(terminal_log::log_diagnostic(0) == "ok");
    assert(terminal_log::log_diagnostic(1) == "invalid_log_ring_or_level");
    assert(terminal_log::log_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
