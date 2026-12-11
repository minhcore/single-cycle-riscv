#!/bin/csh -f
source script/setup.csh

set P = riscv64-linux-gnu-

${P}as -march=rv32i -o $BUILD/$1.o $SIM/$1.s
${P}objcopy -O binary -j .text $BUILD/$1.o $BUILD/$1.bin
od -An -v -tx4 -w4 $BUILD/$1.bin | tr -d ' ' > $BUILD/$1.hex
