# 16-Bit Fixed-Point CORDIC Hardware Implementation (Verilog)

A multiplier-free, 16-bit fixed-point (**Q2.14**) CORDIC RTL module implemented in Verilog to compute sine and cosine functions using only iterative shift, add, and subtract operations.

## Architecture Overview
* **Datapath:** `X`/`Y`/`Z` registers, arithmetic bit shifters, adders/subtractors, a 16-entry `atan` look-up table, and pre-scaled gain compensation (`K_GAIN = 16'h26DD`).
* **Control Unit:** 3-state FSM (`IDLE`, `RUN`, `FINISH`) with `Start`/`Done` handshaking, completing each computation in **16 clock cycles**.

## Repository Structure
* `cordic.v` — Synthesizable 16-bit Q2.14 CORDIC RTL module (datapath + FSM)
* `cordic_test.v` — ModelSim testbench sweeping 49 input angles across `[-1.5, 1.5]` rad
* `check_cordic.m` — MATLAB verification script comparing RTL outputs against built-in `sin`/`cos`

## Simulation & Verification
* **ModelSim (`cordic_test.v`):** Cycle-accurate RTL simulation verifying iterative convergence and `Start`/`Done` handshaking across 49 test angles.
* **MATLAB Error Analysis (`check_cordic.m`):** Hardware outputs cross-checked against MATLAB's built-in `sin`/`cos` functions:
  * **Max absolute error (`sin`):** `4.93×10⁻⁴` (≈ 8 LSB)
  * **Max absolute error (`cos`):** `3.05×10⁻⁴` (≈ 5 LSB)
  * **Resolution:** `1 LSB = 2⁻¹⁴ ≈ 6.1×10⁻⁵` (bounded by 16-bit fixed-point quantization)

### ModelSim Cycle-Accurate Timing Waveform
![ModelSim Waveform](modelsim_waveform.png)

*Example input `Angle_in = -23500` (≈ `-1.434` rad): iterative convergence across clock cycles (`z_reg → 0`, `Cos_out → 2229 (0.136)`, `Sin_out → -16232 (-0.991)`).*

### MATLAB Absolute Error Analysis
![Absolute Error Analysis](error_plots.png)
