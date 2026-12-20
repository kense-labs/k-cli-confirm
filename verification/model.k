import std;
import cli_confirm from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for inp in 0..4 {
        for def_i in 0..2 {
            for inter_i in 0..2 {
                for ay_i in 0..2 {
                    let s = if inp == 0 { "" } else if inp == 1 { "y" } else if inp == 2 { "no" } else { "maybe" };
                    let def_y = def_i == 1;
                    let inter = inter_i == 1;
                    let ay = ay_i == 1;
                    let exp = ay || (inter && inp != 3);
                    let want_acc = if ay { true } else if inp == 0 { def_y } else { inp == 1 };
                    let r = cli_confirm::confirm_choice(s, def_y, inter, ay);
                    let post = if exp {
                        r.rc == 0 && r.accepted == want_acc
                    } else {
                        r.rc > 0 && !r.accepted
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
