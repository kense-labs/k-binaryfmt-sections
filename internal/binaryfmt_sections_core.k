namespace binaryfmt_sections_core;

import std;

fn in_vma(addr: i64, base: i64, size: i64) -> bool {
    return addr >= base && addr < base + size;
}
