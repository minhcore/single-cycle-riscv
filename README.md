# RV32I Single-Cycle (SystemVerilog) on Tang Nano 9K

A simple RISC-V CPU that runs one instruction per clock cycle.

## Supported instructions

`lw`, `sw`, `add`, `sub`, `addi`, `beq`

## Architecture

![Single-Cycle Architecture](docs/Single_Cycle_RISC_V.png)

The decoder table is in `docs/`.

## Folder structure

- `src/`    – CPU source code (SystemVerilog)
- `sim/`    – testbench, test program (`test.s`), memory file (`mem.hex`)
- `cst/`    – pin constraints for Tang Nano 9K
- `script/` – scripts to simulate, synthesize, place & route, and flash
- `docs/`   – schematic and decoder table
- `build/`  – generated files (logs, waveform, bitstream), not in git

## Tools

- OSS CAD Suite: Yosys (synthesis), nextpnr (place & route), gowin_pack, openFPGALoader (flash)
- Icarus Verilog (simulation)
- Surfer (view waveforms)
- RISC-V GNU toolchain (`riscv64-linux-gnu-gcc`, apt package `gcc-riscv64-linux-gnu`) to compile `test.s` into `mem.hex`
- tcsh (scripts)
- Board: Tang Nano 9K

## Next steps

- Upgrade to a pipelined CPU
- Add more instructions

## Reference

Architecture based on *Digital Design and Computer Architecture: RISC-V Edition*
by Sarah L. Harris and David Money Harris.
