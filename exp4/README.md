# Experiment 4: Encoder and Decoder

Design and implement Encoder (4:2) and Decoder (2:4) circuits using Verilog/VHDL. Design testbenches for functional verification, generate timing diagrams, and perform synthesis.

## Files

- `code/encoder4to2.v` - 4:2 encoder
- `code/decoder2to4.v` - 2:4 decoder
- `testbench/encoder4to2_tb.v` - encoder testbench
- `testbench/decoder2to4_tb.v` - decoder testbench

## Simulation

```bash
iverilog -o encoder code/encoder4to2.v testbench/encoder4to2_tb.v
vvp encoder
gtkwave encoder4to2.vcd

iverilog -o decoder code/decoder2to4.v testbench/decoder2to4_tb.v
vvp decoder
gtkwave decoder2to4.vcd
```
