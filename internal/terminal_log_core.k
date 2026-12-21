namespace terminal_log_core;

inline fn passes_filter(level: i64, min_level: i64) -> bool {
    return level >= min_level;
}
