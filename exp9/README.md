# Experiment 9: Sequence Detector using Mealy and Moore FSM

Design and simulate a sequence detector using Mealy and Moore Finite State Machine models in Verilog/VHDL. Create testbenches, verify state transitions using waveform analysis, and perform synthesis.

## Files

- `code/mealy_1011.v` - Mealy sequence detector for 1011
- `code/moore_1011.v` - Moore sequence detector for 1011
- `testbench/sequence_detector_tb.v` - testbench

## Simulation

```bash
iverilog -o seq_detector code/mealy_1011.v code/moore_1011.v testbench/sequence_detector_tb.v
vvp seq_detector
gtkwave sequence_detector.vcd
```
