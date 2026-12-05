# 4-Bit Counter (Verilog)

## Objective
Design and simulate a 4-bit up counter.

## Design
- Counts 0 to 15 on each rising clock edge, then rolls over to 0
- Synchronous, active-high reset

## Files
- `src/counter.v` - counter design
- `tb/tb_counter.v` - testbench
- `results/waveform.png` - simulation waveform

## Tool
Xilinx Vivado, Behavioral Simulation

## Results
- Reset holds the count at 0
- Counter counts 0 to 15 and rolls over
- Reset during counting returns it to 0, then counting resumes
