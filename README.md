# SWYNEX Task 3: Simulate testbench
Simulated digital controller (fictional practice case).

## Files
- `rtl/digital_controller.v`: design under test
- `tb/tb_digital_controller.v`: self-checking testbench
- `data/practice-data.csv`: supplied input (16 cases)
- `data/invalid-cases.csv`: **synthetic** negative cases created by me
- `results/`: simulation log, validation table, waveform (VCD)

## Workflow
practice-data.csv -> testbench -> DUT -> observed vs expected -> sim_log.txt

## Run (Icarus Verilog, from the repository root)
    iverilog -g2012 -o results/sim.out rtl/*.v tb/*.v
    vvp results/sim.out
Waveform: `gtkwave results/wave.vcd`

## Result
16/16 practice cases passed, 0 failed, 2 invalid rows rejected.

## Assumptions and decisions
- out = !reset & enable & input_a & input_b (matches all 16 supplied rows).
- Combinational logic, so there is no clock; reset is active-high and overrides everything.
- All fields must be 0 or 1. Blank or out-of-range rows are rejected, never silently replaced.

## Limitations
- Functional simulation only: no timing, synthesis or hardware test.
- Unknown (x/z) inputs are not tested.
- Invalid rows are checked by the testbench, not by the hardware.
