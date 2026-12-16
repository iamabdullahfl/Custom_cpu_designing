# Custom CPU Design — Verilog HDL

A small accumulator-based CPU design implemented in Verilog. The repository contains the datapath, ALU, instruction/control logic, ROM, arithmetic building blocks, multiplexers, counters, decoders, and simulation testbenches.

![CPU architecture](docs/cpu-architecture.svg)

*This is a high-level architecture illustration. Confirm instruction encodings and cycle timing against the RTL and testbench before treating it as a formal specification.*

## Architecture

The top-level `CPU` module connects an 8-bit accumulator, data register and instruction register; a 4-bit program counter and address register; a 16 × 8 ROM; an 8-bit ALU; and a timing-driven control unit. The control unit combines a counter with a 4-to-16 decoder to produce timing signals.

The current top-level RTL uses timing signals to load the address register from the program counter, fetch an instruction, decode the opcode/address fields, read an operand, and update the accumulator or memory.

## Main modules

| File | Responsibility |
|---|---|
| `CPU.v` | Top-level datapath and control sequencing |
| `ALU_8bit.v`, `ALU_4_BIT.v` | ALU implementations |
| `ControlUnit.v` | Timing control |
| `Decoder.v` | 4-to-16 decoder |
| `ROM_16.v` | Instruction/data memory |
| `counter.v` | Timing counter |
| `adder_8bit.v`, `adder_4_bit.v` | Ripple-carry adders |
| `full_adder.v`, `half_adder.v` | Arithmetic building blocks |
| `mux*.v` | Multiplexer components |
| `tb_*.v` | Module and CPU testbenches |

## Concepts

- Structural Verilog and hierarchical module composition.
- Datapath/control-unit separation.
- Instruction fetch, decode, and execute sequencing.
- Arithmetic and logic operations.
- Register-transfer behavior and synchronous control.
- Testbench-based digital simulation.

## Simulation

The repository includes ModelSim project files and Verilog testbenches. Open the project in ModelSim/Questa, compile the required modules, select a testbench such as `tb_CPU`, and inspect register and output waveforms.

A simulator-independent build script and self-checking assertions would make the project easier to reproduce. Record the simulator version and exact testbench used when publishing waveform results.

## Repository notes

There are backup copies of some Verilog modules and generated simulator files in the repository. They have not been deleted because their status as disposable artifacts has not been verified. Keep canonical RTL files distinct from generated files in future commits.
