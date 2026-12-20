import std;
import ffi_buffer from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let offs = [0, 8, 32];
    let lens = [0, 8, 32];
    for has_ptr in 0..2 {
        for alive in 0..2 {
            for oi in 0..3 {
                for li in 0..3 {
                    let off = offs[oi];
                    let ln = lens[li];
                    let buf = ffi_buffer::ForeignBuffer { base_addr: has_ptr * 4096, len: 32, scope_alive: alive == 1 };
                    let exp = has_ptr == 1 && alive == 1 && ln > 0 && off + ln <= 32;
                    let r = ffi_buffer::borrow_bytes(buf, off, ln);
                    let post = if exp {
                        r.rc == 0 && r.addr == 4096 + off && r.len == ln
                    } else {
                        r.rc > 0 && r.addr == 0
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
