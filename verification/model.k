import std;
import desktop_crash from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for sig_i in 0..3 {
        for fr_i in 0..4 {
            for mf_i in 0..2 {
                let sig = if sig_i == 0 { 0 } else if sig_i == 1 { 11 } else { 99 };
                let fr = if fr_i == 0 { -1 } else if fr_i == 1 { 0 } else if fr_i == 2 { 5 } else { 16 };
                let mf = if mf_i == 0 { 0 } else { 8 };
                let exp = sig >= 1 && sig <= 64 && fr >= 0 && mf > 0;
                let r = desktop_crash::format_crash(sig, fr, mf, 1024);
                let es = if fr > mf { mf } else { fr };
                let post = if exp {
                    r.rc == 0 && r.shown_frames == es && r.truncated == (fr > mf)
                } else {
                    r.rc == 1 && r.shown_frames == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
