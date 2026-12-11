# Experiment 8: Arithmetic Logic Unit (ALU)

Design and implement an Arithmetic Logic Unit (ALU) capable of performing arithmetic and logical operations using Verilog/VHDL. Develop comprehensive testbenches, verify outputs through timing diagrams, and synthesize the design.

## Files

- `code/alu.v` - 4-bit ALU
- `testbench/alu_tb.v` - testbench

## Simulation

```bash
iverilog -o alu_sim code/alu.v testbench/alu_tb.v
vvp alu_sim
gtkwave alu.vcd
```
