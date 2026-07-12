# Architecture Notes

This processor follows a classic five-stage pipeline:

```text
Instruction Fetch -> Decode -> Execute -> Memory -> Write Back
```

The implementation keeps each stage visible in the source instead of hiding the design behind a large monolithic module. That makes the project easier to inspect, simulate, and explain.

## Main Modules

| Area | Files |
| --- | --- |
| Top-level control and wiring | `src/Controller.v` |
| Instruction fetch | `src/InstructionFetchUnit.v`, `src/ProgramCounter.v`, `src/PCAdder.v`, `src/InstructionMemory.v` |
| Datapath helpers | `src/DP_Copm.v`, `src/ALU32Bit.v`, `src/RegisterFile.v` |
| Pipeline registers | `src/if_id_reg.v`, `src/ID_EX_REG.v`, `src/EX_MEM_Reg.v`, `src/MEM_WB_REG.v` |
| Hazard handling | `src/ForwardingControl.v`, `src/HazardDetector.v` |
| Branch behavior | `src/BranchPredictor.v` |
| Data memory | `src/DataMemory.v` |

## Pipeline Behavior

The controller connects the fetch, decode, execute, memory, and write-back stages through explicit pipeline registers. Control signals move through the pipeline with the instruction they belong to, which makes data and control dependencies easier to reason about during simulation.

Forwarding paths are used to resolve common read-after-write hazards without waiting for values to fully reach the write-back stage. The hazard detector can stall the pipeline when a value is still not available early enough, such as a load-use dependency.

Branches are handled with a simple predictor and correction path. If the branch prediction is wrong, the controller redirects the PC and flushes the affected instruction path.

## Supported Instruction Groups

The design includes arithmetic, logical, memory, jump, and branch-style operations, including:

- Arithmetic/logical: `add`, `addi`, `sub`, `and`, `or`, `slt`, `slti`
- Memory: `lw`, `sw`
- Control flow: `j`, `jal`, `jr`, `beq`, plus additional branch conditions present in the controller

## Simulation Input

Instruction memory and data memory are initialized from:

- `memory/INSTRUCTIONS.mem`
- `memory/DATANUMBER.mem`

These files can be swapped to test different instruction streams and data sets.
