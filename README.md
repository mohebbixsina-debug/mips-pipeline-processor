# Pipelined MIPS Processor

This project is a Verilog implementation of a pipelined MIPS-style processor. It was originally built as a computer architecture course project, then cleaned up into a small portfolio repository with the source files, memory images, simulation entry point, and design visuals separated into a more readable structure.

The interesting part of the project is not just the datapath itself, but the control logic around it: pipeline registers, forwarding, hazard detection, branch handling, and a simple branch predictor all work together to keep instructions moving through the processor.

![Datapath sketch](assets/datapath.png)

## What It Includes

- A five-stage pipeline structure with IF, ID, EX, MEM, and WB stages.
- Pipeline registers between stages.
- Forwarding logic for data hazards.
- Hazard detection and stall control.
- Branch prediction and branch correction logic.
- Instruction and data memory modules initialized from `.mem` files.
- A ModelSim/Questa testbench setup.
- Report-derived design visuals kept as images, without the original report document.

## Repository Layout

```text
.
|-- assets/      # Cropped design and simulation images
|-- memory/      # Instruction and data memory initialization files
|-- sim/         # ModelSim/Questa simulation script
|-- src/         # Verilog source files
`-- testbench/   # Simulation testbench
```

## Design Notes

The top-level processor controller is in `src/Controller.v`. It wires together the instruction fetch unit, register file, ALU, memories, pipeline registers, forwarding unit, hazard detector, and branch predictor.

For a more detailed walkthrough of the design, see `docs/architecture.md`.

The memory initialization files are intentionally kept in `memory/` so the test program is easy to find and modify:

- `memory/INSTRUCTIONS.mem`
- `memory/DATANUMBER.mem`

The original report PDF is not included here. Only the useful visuals were kept, so the repository stays focused on the implementation.

## Simulation

This project was developed around ModelSim/Questa-style Verilog simulation. From the repository root, run:

```tcl
do sim/modelsim.do
```

The script compiles the Verilog files, loads `pipeline_cpu_tb`, runs the simulation, and exits.

![Simulation waveform](assets/simulation-result.png)

## Control Logic

The processor supports arithmetic, logical, memory, jump, and branch instructions. The control unit generates the pipeline control signals and cooperates with forwarding and hazard detection to handle dependencies between instructions.

![Control signal table](assets/control-signals.png)

## Notes

This is an educational processor design, not a production CPU core. The goal was to make the pipeline behavior visible and understandable through Verilog modules and simulation rather than to optimize for synthesis, timing closure, or FPGA deployment.
