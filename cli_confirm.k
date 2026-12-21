namespace cli_confirm;

import std;
import .internal.cli_confirm_core;

struct ConfirmResult {
    ok:           bool = false,
    rc:           i64  = 0,
    accepted:     bool = false,
    used_default: bool = false,
}

inline fn confirm_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "non_interactive_requires_explicit_yes"; }
    if rc == 2 { return "invalid_confirmation_input"; }
    return "unknown_error";
}

inline fn confirm_choice(input: const u8[:], default_yes: bool, interactive: bool, assume_yes: bool) -> ConfirmResult {
    if assume_yes {
        return ConfirmResult { ok: true, rc: 0, accepted: true, used_default: false };
    }
    if !interactive {
        return ConfirmResult { ok: false, rc: 1, accepted: false, used_default: false };
    }
    let kind = cli_confirm_core::parse_yn(input);
    if kind == 0 {
        return ConfirmResult { ok: true, rc: 0, accepted: default_yes, used_default: true };
    }
    if kind == 1 {
        return ConfirmResult { ok: true, rc: 0, accepted: true, used_default: false };
    }
    if kind == 2 {
        return ConfirmResult { ok: true, rc: 0, accepted: false, used_default: false };
    }
    return ConfirmResult { ok: false, rc: 2, accepted: false, used_default: false };
}
