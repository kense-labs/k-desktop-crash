namespace desktop_crash;

import std;
import .internal.desktop_crash_core;

struct CrashSummary {
    ok:           bool = false,
    rc:           i64  = 0,
    shown_frames: i64  = 0,
    truncated:    bool = false,
    fingerprint:  i64  = 0,
}

inline fn crash_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_crash_signal_or_frames"; }
    return "unknown_error";
}

inline fn format_crash(signal_no: i64, frames: i64, max_frames: i64, fault_addr: i64) -> CrashSummary {
    if signal_no <= 0 || signal_no > 64 || frames < 0 || max_frames <= 0 || fault_addr < 0 {
        return CrashSummary { ok: false, rc: 1, .. };
    }
    let shown = if frames > max_frames { max_frames } else { frames };
    let fp = desktop_crash_core::crash_fingerprint(signal_no, fault_addr);
    return CrashSummary { ok: true, rc: 0, shown_frames: shown, truncated: frames > max_frames, fingerprint: fp };
}
