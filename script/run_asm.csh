#!/bin/csh -f
source script/setup.csh

set N = prog
if ($#argv) set N = $argv[1]
set P = riscv64-linux-gnu-
set L = $BUILD/asm.log

${P}gcc -march=rv32i -mabi=ilp32 -nostdlib -Ttext=0 -o $BUILD/$N.elf $SIM/$N.s >& $L
if ($status) goto fail

${P}objcopy -O binary $BUILD/$N.elf $BUILD/$N.bin
od -An -v -tx4 -w4 $BUILD/$N.bin | tr -d ' ' > $BUILD/$N.hex
${P}objdump -d $BUILD/$N.elf > $BUILD/$N.lst

echo "ASM OK" | tee -a $L
exit 0

fail:
echo "ASM FAIL, log file in $L"
exit 1