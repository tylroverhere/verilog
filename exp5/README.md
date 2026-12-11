# Experiment 5: SR, JK, D, and T Flip-Flops

Design and simulate SR, JK, D, and T Flip-Flops using Verilog/VHDL. Create testbenches to verify characteristic behavior through timing waveforms and perform synthesis.

## Files

- `code/flipflops.v` - SR, JK, D, and T flip-flop modules
- `testbench/flipflops_tb.v` - testbench

## Simulation

```bash
iverilog -o flipflops code/flipflops.v testbench/flipflops_tb.v
vvp flipflops
gtkwave flipflops.vcd
```
