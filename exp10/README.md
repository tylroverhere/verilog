# Experiment 10: Traffic Light Controller / PWM Generator

Design of Traffic Light Controller / PWM Generator using Verilog HDL.

## Files

- `code/traffic_light.v` - traffic light controller
- `code/pwm_generator.v` - PWM generator
- `testbench/traffic_light_tb.v` - traffic light controller testbench
- `testbench/pwm_generator_tb.v` - PWM generator testbench

## Simulation

```bash
iverilog -o traffic_light code/traffic_light.v testbench/traffic_light_tb.v
vvp traffic_light
gtkwave traffic_light.vcd

iverilog -o pwm code/pwm_generator.v testbench/pwm_generator_tb.v
vvp pwm
gtkwave pwm.vcd
```
