# 16-Bit Fixed-Point CORDIC Hardware Implementation (Verilog)

A multiplier-free, 16-bit fixed-point (**Q2.14**) CORDIC RTL module implemented in Verilog to compute sine and cosine functions using only iterative shift, add, and subtract operations.

## Architecture Overview
* **Datapath:** X/Y/Z registers, arithmetic bit shifters, adders/subtractors, a 16-entry `atan` look-up table, and pre-scaled gain compensation (`K_GAIN = 16'h26DD`).
* **Control Unit:** 3-state FSM (`IDLE`, `RUN`, `FINISH`) with `Start`/`Done` handshaking, completing each computation in **16 clock cycles**.

## Simulation & Verification
* **ModelSim (`cordic_test.v`):** Cycle-accurate RTL simulation sweeping input angles across `[-1.5, 1.5]` rad and verifying `Start`/`Done` handshaking.
* **MATLAB Error Analysis:** Hardware outputs cross-checked against MATLAB's built-in `sin`/`cos` functions, achieving a maximum absolute error **below 5×10⁻⁴** (bounded by 16-bit fixed-point truncation).

### MATLAB Absolute Error Analysis
![Absolute Error Analysis](Error_Plots.jpeg)

### ModelSim Cycle-Accurate Timing Waveform
![ModelSim Waveform](Wave2.png)
