import std;
import ffi_buffer from "..";

fn main() {
    let b = ffi_buffer::ForeignBuffer { base_addr: 4096, len: 64, scope_alive: true };
    let v = ffi_buffer::borrow_bytes(b, 8, 16);
    assert(v.ok && v.addr == 4104 && v.len == 16);

    let dead = ffi_buffer::ForeignBuffer { base_addr: 4096, len: 64, scope_alive: false };
    let r = ffi_buffer::borrow_bytes(dead, 0, 8);
    assert(!r.ok && r.rc == 1);
    assert(ffi_buffer::buffer_diagnostic(r.rc) == "null foreign pointer or expired borrow scope");

    let oob = ffi_buffer::borrow_bytes(b, 60, 8);
    assert(!oob.ok && oob.rc == 2);
    assert(ffi_buffer::buffer_diagnostic(99) == "borrow slice exceeds foreign buffer bounds");
    print("E2E OK");
}
