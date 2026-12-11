# RV32I Single-Cycle (SystemVerilog) on Tang Nano 9K

A simple RISC-V CPU that runs one instruction per clock cycle.

## Supported instructions

`lw`, `sw`, `add`, `sub`, `addi`, `beq`, `jal`

## Architecture

![Single-Cycle Architecture](docs/Single_Cycle_RISC_V.png)

The decoder table is in `docs/`.

## Simulation result

Waveform of the test program `sim/test.s`:

![Waveform](docs/waveform.png)

## Folder structure

- `src/`    – CPU source code (SystemVerilog)
- `sim/`    – testbench, test program (`test.s`), memory file (`mem.hex`)
- `cst/`    – pin constraints for Tang Nano 9K
- `script/` – scripts to assemble, simulate, synthesize, place & route, and flash
- `docs/`   – schematic, decoder table, waveform
- `build/`  – generated files (logs, waveform, bitstream), not in git

## Tools

- OSS CAD Suite: Yosys (synthesis), nextpnr (place & route), gowin_pack, openFPGALoader (flash)
- Icarus Verilog (simulation)
- Surfer (view waveforms)
- RISC-V GNU binutils (`riscv64-linux-gnu-as`, `riscv64-linux-gnu-objcopy`, apt package `binutils-riscv64-linux-gnu`) to turn `test.s` into `mem.hex`
- tcsh (scripts)
- Board: Tang Nano 9K

## Usage

Run from the project root. `run_asm.csh` takes the name of the `.s` file in `sim/` without extension:

    csh script/run_asm.csh test

## Next steps

- Upgrade to a pipelined CPU
- Add more instructions

## Reference

Architecture based on *Digital Design and Computer Architecture: RISC-V Edition*
by Sarah L. Harris and David Money Harris.