# Parameterized N-Bit Adder (Verilog)

A clean, synthesizable, parameterized N-bit adder module written in Verilog with carry-in (`cin`) and carry-out (`cout`) support, complete with a self-checking testbench.

## Features
- **Configurable Bit-Width:** Easily scales to any bit-width (4-bit, 8-bit, 32-bit, 64-bit, etc.) via the `WIDTH` parameter (defaults to `8`).
- **Synthesis-Friendly:** Written using continuous assignment (`assign {cout, sum} = a + b + cin;`) so FPGA synthesis tools (Vivado, Quartus, Yosys) automatically infer dedicated fast carry chains.
- **Self-Checking Testbench:** Includes directed edge-case checks (zero inputs, overflow, maximum values) and 50 randomized test vectors with automated pass/fail verification.
- **Waveform Ready:** Generates a `.vcd` dump file for visual debugging in GTKWave.

## Repository Structure

```text
fpga-parameterized-adder/
├── README.md
├── src/
│   └── adder.v          # Parameterized N-bit adder RTL module
└── tb/
    └── adder_tb.v       # Self-checking testbench
