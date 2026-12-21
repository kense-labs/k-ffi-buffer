namespace ffi_buffer;

import std;
import .internal.ffi_buffer_core;

struct ForeignBuffer {
    base_addr:   i64  = 0,
    len:         i64  = 0,
    scope_alive: bool = false,
}

struct BorrowedBytes {
    ok:   bool = false,
    rc:   i64  = 0,
    addr: i64  = 0,
    len:  i64  = 0,
}

inline fn buffer_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "null foreign pointer or expired borrow scope"; }
    return "borrow slice exceeds foreign buffer bounds";
}

inline fn borrow_bytes(buf: const ForeignBuffer&, offset: i64, len: i64) -> BorrowedBytes {
    if buf.base_addr == 0 || !buf.scope_alive || buf.len <= 0 {
        return BorrowedBytes { ok: false, rc: 1, .. };
    }
    if !ffi_buffer_core::subslice_fits(buf.len, offset, len) {
        return BorrowedBytes { ok: false, rc: 2, .. };
    }
    return BorrowedBytes { ok: true, rc: 0, addr: buf.base_addr + offset, len: len };
}
