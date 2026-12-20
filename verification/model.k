import std;
import locale_a11y from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for role in 0..5 {
        for hid in 0..2 {
            for dis in 0..2 {
                for ll in 0..2 {
                    let valid_r = role <= 3;
                    let inter = role >= 1 && role <= 3;
                    let exp = valid_r && (hid == 1 || !inter || ll > 0);
                    let r = locale_a11y::expose_tree(role, hid == 1, dis == 1, ll * 5);
                    let post = if exp {
                        r.rc == 0 && r.exposed == (hid == 0) && r.focusable == (hid == 0 && inter && dis == 0)
                    } else {
                        r.rc > 0 && !r.exposed
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
