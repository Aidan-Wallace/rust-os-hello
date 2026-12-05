#![no_std]
#![no_main]

use core::panic::PanicInfo;

/// VGA text buffer starts at 0xb8000
static mut VGA_BUFFER: *mut u8 = 0xb8000 as *mut u8;

/// Entry point - the bootloader jumps here
#[no_mangle]
pub extern "C" fn _start() -> ! {
    unsafe {
        print("Hello World from Rust OS!");
    }
    
    loop {}
}

unsafe fn print(s: &str) {
    let mut offset = 0;
    for byte in s.bytes() {
        *VGA_BUFFER.offset(offset * 2) = byte;
        *VGA_BUFFER.offset(offset * 2 + 1) = 0x0F; // Light gray on black
        offset += 1;
    }
}

#[panic_handler]
fn panic(_info: &PanicInfo) -> ! {
    loop {}
}