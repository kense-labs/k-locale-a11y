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
    print("E2E OK");
}
