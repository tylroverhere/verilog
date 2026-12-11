# Experiment 6: Synchronous and Asynchronous Counters

Design and implement synchronous and asynchronous counters (Up, Down, and Mod-N counters) using Verilog/VHDL. Verify operation using testbenches and timing diagrams.

## Files

- `code/sync_counter.v` - synchronous up/down counter
- `code/async_up_counter.v` - asynchronous up counter
- `code/mod10_sync_counter.v` - synchronous MOD-10 counter
- `testbench/Sync_counter_tb.v` - synchronous up/down counter testbench
- `testbench/tb_async_up_counter.v` - asynchronous up counter testbench
- `testbench/mod10_sync_counter_tb.v` - MOD-10 counter testbench

## Simulation

```bash
iverilog -o up_down_counter code/sync_counter.v testbench/Sync_counter_tb.v
vvp up_down_counter
gtkwave up_down_counter.vcd

iverilog -o async_up_counter code/async_up_counter.v testbench/tb_async_up_counter.v
vvp async_up_counter
gtkwave async_up_counter.vcd

iverilog -o mod10_counter code/mod10_sync_counter.v testbench/mod10_sync_counter_tb.v
vvp mod10_counter
gtkwave mod10_sync_counter.vcd
```
