import std;
import binaryfmt_sections from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let sm = binaryfmt_sections::SectionMap { .. };
    let addrs = [0, 4095, 4096, 4200, 4607, 4608, 8192, 8300, 9000];
    for rep in 0..2 {
        for ai in 0..9 {
            let a = addrs[ai];
            let exp = a >= 4096 && a < 4608;
            let r = binaryfmt_sections::map_address(sm, a);
            let post = if exp { r.rc == 0 && r.file_offset == 64 + (a - 4096) } else { r.rc > 0 && r.file_offset == -1 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
