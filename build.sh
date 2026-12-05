#!/bin/bash
set -e

# Build the kernel
cargo build --release

# Copy the kernel to boot directory
mkdir -p boot
cp target/x86_64-unknown-none/release/rust-os-hello boot/rust-os-hello.sys

echo "Build complete. Kernel at boot/rust-os-hello.sys"
echo "Run: qemu-system-x86_64 -bios OVMF.fd -drive format=raw,file=fat:rw:boot -serial stdio"