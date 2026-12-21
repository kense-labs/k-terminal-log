namespace terminal_log;

import std;
import .internal.terminal_log_core;

struct LogRing {
    cap:       i64 = 8,
    stored:    i64 = 0,
    evicted:   i64 = 0,
    matched:   i64 = 0,
    min_level: i64 = 1,
}

struct AppendResult {
    ok:      bool = false,
    rc:      i64  = 0,
    stored:  i64  = 0,
    evicted: bool = false,
    visible: bool = false,
}

inline fn log_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_log_ring_or_level"; }
    return "unknown_error";
}

// level: 0=debug, 1=info, 2=warn, 3=error
inline fn append_line(log: LogRing&, level: i64) -> AppendResult {
    if log.cap <= 0 || log.stored < 0 || level < 0 || level > 3 || log.min_level < 0 || log.min_level > 3 {
        return AppendResult { ok: false, rc: 1, .. };
    }
    var ev = false;
    if log.stored >= log.cap {
        log.evicted += 1;
        ev = true;
    } else {
        log.stored += 1;
    }
    let vis = terminal_log_core::passes_filter(level, log.min_level);
    if vis { log.matched += 1; }
    return AppendResult { ok: true, rc: 0, stored: log.stored, evicted: ev, visible: vis };
}
