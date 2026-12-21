namespace locale_a11y;

import std;
import .internal.locale_a11y_core;

struct A11yNode {
    ok:        bool = false,
    rc:        i64  = 0,
    exposed:   bool = false,
    focusable: bool = false,
}

inline fn a11y_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_aria_role"; }
    if rc == 2 { return "missing_accessible_name"; }
    return "unknown_error";
}

inline fn expose_tree(role: i64, hidden: bool, disabled: bool, label_len: i64) -> A11yNode {
    if role < 0 || role > 3 || label_len < 0 {
        return A11yNode { ok: false, rc: 1, .. };
    }
    if hidden {
        return A11yNode { ok: true, rc: 0, exposed: false, focusable: false };
    }
    let interactive = locale_a11y_core::is_interactive(role);
    if interactive && label_len == 0 {
        return A11yNode { ok: false, rc: 2, .. };
    }
    return A11yNode { ok: true, rc: 0, exposed: true, focusable: interactive && !disabled };
}
