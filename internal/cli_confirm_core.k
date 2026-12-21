namespace cli_confirm_core;

import std;

inline fn parse_yn(s: const u8[:]) -> i64 {
    if s == "" { return 0; }
    if s == "y" || s == "Y" || s == "yes" || s == "YES" { return 1; }
    if s == "n" || s == "N" || s == "no" || s == "NO" { return 2; }
    return -1;
}
