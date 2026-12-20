import std;
import binaryfmt_sections from "..";

fn main() {
    let sm = binaryfmt_sections::SectionMap { .. };
    let r = binaryfmt_sections::map_address(sm, 4196);
    assert(r.ok && r.section_idx == 0 && r.file_offset == 164);

    let bss = binaryfmt_sections::map_address(sm, 8200);
    assert(!bss.ok && bss.rc == 1);
    assert(binaryfmt_sections::sections_diagnostic(bss.rc) == "virtual address falls in NOBITS/BSS section without file backing");

    assert(!binaryfmt_sections::map_address(sm, 100).ok);
    print("E2E OK");
}
