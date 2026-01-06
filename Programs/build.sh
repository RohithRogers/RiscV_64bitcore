#!/usr/bin/env bash
set -e

# --------------------------
# Usage check
# --------------------------
if [ $# -ne 1 ]; then
    echo "Usage: ./build.sh <file.S | file.c>"
    exit 1
fi

SRC="$1"

# --------------------------
# Toolchain
# --------------------------
CC=riscv64-unknown-elf-gcc
OBJCOPY=riscv64-unknown-elf-objcopy

# --------------------------
# Output files
# --------------------------
ELF=program.elf
BIN=program.bin
HEX=program.hex
LINKER=link.ld

echo "=================================="
echo " Building RV64I Program"
echo " Source : $SRC"
echo "=================================="

# --------------------------
# Compile (RV64I, bare metal)
# --------------------------
$CC \
    -march=rv64i \
    -mabi=lp64 \
    -nostdlib \
    -ffreestanding \
    -T $LINKER \
    "$SRC" \
    -o "$ELF"

echo "[1] ELF generated: $ELF"

# --------------------------
# ELF → RAW binary
# --------------------------
$OBJCOPY -O binary "$ELF" "$BIN"
echo "[2] BIN generated: $BIN"

# --------------------------
# BIN → instruction HEX (32-bit words)
# --------------------------
rm -f "$HEX"
od -An -tx4 -w4 -v "$BIN" | tr -d ' ' > "$HEX"

echo "[3] HEX generated: $HEX"
echo "=================================="
echo " DONE"
echo "=================================="

