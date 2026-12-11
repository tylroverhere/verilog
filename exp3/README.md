# Experiment 3: Multiplexer and Demultiplexer

Design and verify Multiplexer (2:1, 4:1) and Demultiplexer circuits using Verilog/VHDL. Create testbenches, analyze simulation waveforms, and synthesize the designs.

## Files

- `code/mux2to1.v` - 2:1 multiplexer
- `code/mux4to1.v` - 4:1 multiplexer
- `code/demux1to2.v` - 1:2 demultiplexer
- `code/demux1to4.v` - 1:4 demultiplexer
- `testbench/mux2to1_tb.v` - 2:1 multiplexer testbench
- `testbench/mux4to1_tb.v` - 4:1 multiplexer testbench
- `testbench/demux1to2_tb.v` - 1:2 demultiplexer testbench
- `testbench/demux1to4_tb.v` - 1:4 demultiplexer testbench

## Simulation

```bash
iverilog -o mux2to1 code/mux2to1.v testbench/mux2to1_tb.v
vvp mux2to1
gtkwave mux2to1.vcd

iverilog -o mux4to1 code/mux4to1.v testbench/mux4to1_tb.v
vvp mux4to1
gtkwave mux4to1.vcd

iverilog -o demux1to2 code/demux1to2.v testbench/demux1to2_tb.v
vvp demux1to2
gtkwave demux1to2.vcd

iverilog -o demux1to4 code/demux1to4.v testbench/demux1to4_tb.v
vvp demux1to4
gtkwave demux1to4.vcd
```
