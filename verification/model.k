import std;
import visual_export from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for w_i in 0..2 {
        for h_i in 0..2 {
            for p_i in 0..6 {
                let w = w_i * 200;
                let h = h_i * 150;
                let pr = if p_i == 0 { -5 } else if p_i == 1 { 0 } else if p_i == 2 { 1 } else if p_i == 3 { 50 } else if p_i == 4 { 10000 } else { 20000 };
                let exp = w > 0 && h > 0 && pr >= 0 && pr <= 10000;
                let r = visual_export::export_svg(w, h, pr);
                let post = if exp {
                    r.rc == 0 && r.estimated_bytes == 48 + pr * 24 && r.header.len > 0
                } else {
                    r.rc > 0 && r.estimated_bytes == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
