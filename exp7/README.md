# Experiment 7: Shift Registers (SISO, SIPO, PISO, PIPO)

Design and implement Shift Registers (SISO, SIPO, PISO, PIPO) using Verilog/VHDL. Create testbenches to analyze data transfer operations through waveforms and perform synthesis.

## Files

- `code/siso.v` - serial-in serial-out shift register
- `code/sipo.v` - serial-in parallel-out shift register
- `code/piso.v` - parallel-in serial-out shift register
- `code/pipo.v` - parallel-in parallel-out shift register
- `testbench/shift_registers_tb.v` - testbench

## Simulation

```bash
iverilog -o shiftreg code/siso.v code/sipo.v code/piso.v code/pipo.v testbench/shift_registers_tb.v
vvp shiftreg
gtkwave shift_registers.vcd
```
