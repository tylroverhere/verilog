# Experiment 1: Introduction to HDL Programming and Simulation

Design, develop, and verify basic logic gates (AND, OR, NOT, NAND, NOR, XOR) using Verilog/VHDL.

## Files

- `code/basic_gates.v` - basic logic gates (AND, OR, NOT, NAND, NOR, XOR, XNOR)
- `testbench/basic_gates_tb.v` - testbench

## Simulation

```bash
iverilog -o basic_gates code/basic_gates.v testbench/basic_gates_tb.v
vvp basic_gates
gtkwave basic_gates.vcd
```
