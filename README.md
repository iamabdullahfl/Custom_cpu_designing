# Custom CPU Design — Verilog HDL

A small accumulator-based CPU design implemented in Verilog. The repository contains the datapath, ALU, instruction/control logic, ROM, arithmetic building blocks, multiplexers, counters, decoders, and simulation testbenches.

## Architecture overview

The top-level `CPU` module connects:

- An 8-bit accumulator (`AC`), data register (`DR`), and instruction register (`IR`).
- A 4-bit program counter (`PC`) and address register (`AR`).
- A 16 × 8 instruction/data ROM.
- An 8-bit ALU.
- A control unit driven by a timing counter and 4-to-16 decoder.

The control sequence uses timing signals to fetch an instruction, decode its opcode/address fields, read data, and execute the operation. The ALU is built from structural Verilog components and supports arithmetic and bitwise operations selected by opcode bits.

## Main modules

| File | Responsibility |
|---|---|
| `CPU.v` | Top-level datapath and control sequencing |
| `ALU_8bit.v`, `ALU_4_BIT.v` | ALU implementations |
| `ControlUnit.v` | Timing control |
| `Decoder.v` | 4-to-16 decoder |
| `ROM_16.v` | 16-word, 8-bit memory |
| `counter.v` | Timing counter |
| `adder_8bit.v`, `adder_4_bit.v` | Ripple-carry adders |
| `full_adder.v`, `half_adder.v` | Arithmetic building blocks |
| `mux*.v` | Multiplexer components |
| `tb_*.v` | Module and CPU testbenches |

## Concepts demonstrated

- Structural Verilog and hierarchical module composition.
- Datapath/control-unit separation.
- Instruction fetch/decode/execute sequencing.
- Arithmetic and logic operations.
- Register-transfer behavior and synchronous control.
- Testbench-based digital simulation.

## Simulation

The repository includes ModelSim project files (`CA.mpf`, `CA.cr.mti`) and Verilog testbenches. Open the project in ModelSim/Questa, compile the required modules, select a testbench such as `tb_CPU` or `tb_alu_4bit`, and inspect the register and output waveforms.

A simulator-independent build script and self-checking assertions would be useful next additions.

## Repository cleanup notes

The repository currently includes editor-generated `.bak` copies alongside source files. They are retained for now; review and remove obsolete backups only after confirming the canonical module versions.
