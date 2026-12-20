import std;
import desktop_crash from "..";

fn main() {
    let r = desktop_crash::format_crash(11, 20, 8, 4096);
    assert(r.ok && r.shown_frames == 8 && r.truncated && r.fingerprint >= 0);

    let bad = desktop_crash::format_crash(0, 5, 8, 0);
    assert(!bad.ok && bad.rc == 1);
    assert(desktop_crash::crash_diagnostic(bad.rc) == "invalid_crash_signal_or_frames");

    let full = desktop_crash::format_crash(6, 4, 8, 128);
    assert(full.ok && full.shown_frames == 4 && !full.truncated);
    print("E2E OK");
}
