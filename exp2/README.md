# Experiment 2: Half Adder and Full Adder

Design and implement Half Adder and Full Adder using behavioral, dataflow, and structural modeling styles in Verilog/VHDL. Develop testbenches, verify functionality through timing diagrams, and perform synthesis.

## Files

- `code/half_adder_dataflow.v` - half adder (dataflow)
- `code/half_adder_behavioral.v` - half adder (behavioral)
- `code/half_adder_structural.v` - half adder (structural)
- `code/full_adder_dataflow.v` - full adder (dataflow)
- `code/full_adder_behavioral.v` - full adder (behavioral)
- `code/full_adder_structural.v` - full adder (structural)
- `testbench/half_adder_tb.v` - half adder testbench
- `testbench/full_adder_tb.v` - full adder testbench

## Simulation

```bash
iverilog -o half_adder code/half_adder_dataflow.v code/half_adder_behavioral.v code/half_adder_structural.v testbench/half_adder_tb.v
vvp half_adder
gtkwave half_adder.vcd

iverilog -o full_adder code/full_adder_dataflow.v code/full_adder_behavioral.v code/full_adder_structural.v testbench/full_adder_tb.v
vvp full_adder
gtkwave full_adder.vcd
```
