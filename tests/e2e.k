import std;
import locale_a11y from "..";

fn main() {
    let btn = locale_a11y::expose_tree(1, false, false, 6);
    assert(btn.ok && btn.exposed && btn.focusable);

    let nolbl = locale_a11y::expose_tree(1, false, false, 0);
    assert(!nolbl.ok && nolbl.rc == 2);
    assert(locale_a11y::a11y_diagnostic(nolbl.rc) == "missing_accessible_name");

    let hid = locale_a11y::expose_tree(1, true, false, 0);
    assert(hid.ok && !hid.exposed && !hid.focusable);
    assert(locale_a11y::a11y_diagnostic(0) == "ok");
    assert(locale_a11y::a11y_diagnostic(1) == "invalid_aria_role");
    assert(locale_a11y::a11y_diagnostic(2) == "missing_accessible_name");
    assert(locale_a11y::a11y_diagnostic(99) == "unknown_error");
    let cov_r_1 = locale_a11y::expose_tree(-1, false, false, 6);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    print("E2E OK");
}
