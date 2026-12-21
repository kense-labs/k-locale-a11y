namespace locale_a11y_core;

// role: 0=group, 1=button, 2=textbox, 3=checkbox
inline fn is_interactive(role: i64) -> bool {
    return role >= 1 && role <= 3;
}
