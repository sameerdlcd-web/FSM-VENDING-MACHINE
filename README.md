# FSM-Based Vending Machine Controller

A 5-state Moore FSM written in SystemVerilog and synthesized with AMD/Xilinx Vivado.

## Design
- Product price: ₹15
- Coin inputs: ₹5 and ₹10 (one-clock-cycle pulses)
- States: IDLE, S5, S10, S15, DISPENSE
- Output: dispense
- Reset: active-high asynchronous reset

## Repository structure
- rtl/vending_machine.sv — synthesizable RTL
- testbench/vending_machine_tb.v — simulation testbench
- simulation/waveform_reference.md — waveform notes
- synthesis/utilization_report.txt — Vivado utilization summary
- synthesis/power_report.txt — Vivado power summary
- synthesis/schematic_reference.md — schematic notes

## Simulation
Run in QuestaSim/ModelSim:
`tcl
vlog rtl/vending_machine.sv
vlog testbench/vending_machine_tb.v
vsim -voptargs=+acc tb
add wave *
run -all
`

## Synthesis results
Vivado synthesis target: xc7vx485tffg1157-1.

| Metric | Result |
|---|---:|
| Slice LUTs | 3 |
| Slice registers | 3 |
| Bonded IOBs | 5 |
| DSPs | 0 |
| BRAM tiles | 0 |
| BUFGCTRL | 1 |

The power report estimates 0.892 W total on-chip power with Low confidence. The design is only synthesized; no clock constraints or simulation activity file were supplied. This is a preliminary estimate for the selected FPGA device, not a measured power result or ASIC PPA figure.