namespace desktop_crash_core;

inline fn crash_fingerprint(sig: i64, addr: i64) -> i64 {
    return ((sig * 131 + addr) % 99991 + 99991) % 99991;
}
