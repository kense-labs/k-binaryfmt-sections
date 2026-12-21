namespace binaryfmt_sections;

import std;
import .internal.binaryfmt_sections_core;

struct SectionMap {
    count:     i64    = 2,
    vmas:      i64[8] = [4096, 8192, 0, 0, 0, 0, 0, 0],
    sizes:     i64[8] = [512, 256, 0, 0, 0, 0, 0, 0],
    file_offs: i64[8] = [64, 0, 0, 0, 0, 0, 0, 0],
    nobits:    i64[8] = [0, 1, 0, 0, 0, 0, 0, 0], // section 1 is .bss
}

struct MappedAddr {
    ok:          bool = false,
    rc:          i64  = 0,
    section_idx: i64  = -1,
    file_offset: i64  = -1,
}

fn sections_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "virtual address falls in NOBITS/BSS section without file backing"; }
    return "virtual address not mapped by any section";
}

fn map_address(t: const SectionMap&, vaddr: i64) -> MappedAddr {
    for i in 0..t.count {
        if binaryfmt_sections_core::in_vma(vaddr, t.vmas[(i) & 7], t.sizes[(i) & 7]) {
            if t.nobits[i] == 1 {
                return MappedAddr { ok: false, rc: 1, section_idx: i, file_offset: -1 };
            }
            let foff = t.file_offs[(i) & 7] + (vaddr - t.vmas[(i) & 7]);
            return MappedAddr { ok: true, rc: 0, section_idx: i, file_offset: foff };
        }
    }
    return MappedAddr { ok: false, rc: 2, .. };
}
