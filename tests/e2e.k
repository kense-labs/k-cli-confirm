import std;
import cli_confirm from "..";

fn main() {
    let r1 = cli_confirm::confirm_choice("yes", false, true, false);
    assert(r1.ok && r1.accepted && !r1.used_default);
    let r2 = cli_confirm::confirm_choice("", true, true, false);
    assert(r2.ok && r2.accepted && r2.used_default);

    let e1 = cli_confirm::confirm_choice("yes", true, false, false);
    assert(!e1.ok && e1.rc == 1);
    assert(cli_confirm::confirm_diagnostic(e1.rc) == "non_interactive_requires_explicit_yes");

    let r3 = cli_confirm::confirm_choice("bad", false, false, true);
    assert(r3.ok && r3.accepted);
    print("E2E OK");
}
