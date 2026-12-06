# Parameterized N-Bit Adder (Verilog) — Spartan-7 FPGA

A clean, synthesizable, parameterized N-bit adder module written in Verilog with carry-in (`cin`) and carry-out (`cout`) support, verified with a self-checking testbench and configured for a **Xilinx XC7S50-CSG324 Spartan-7 FPGA**.

## Features
- **Configurable Bit-Width:** Easily scales to any bit-width (4-bit, 8-bit, 32-bit, 64-bit, etc.) via the `WIDTH` parameter (defaults to `8`).
- **Synthesis-Friendly:** Written using continuous assignment (`assign {cout, sum} = a + b + cin;`) so FPGA synthesis tools automatically infer dedicated fast carry chains.
- **Spartan-7 Ready:** Includes a 4-bit hardware wrapper (`top_adder.v`), pin constraints (`spartan7_adder.xdc`), and a Vivado Tcl build script (`build.tcl`).
- **Self-Checking Testbench:** Includes directed edge-case checks and 50 randomized test vectors with automated pass/fail verification.

## Repository Structure

```text
fpga-parameterized-adder/
├── README.md
├── .gitignore
├── src/
│   ├── adder.v               # Parameterized N-bit adder RTL module
│   └── top_adder.v           # Spartan-7 hardware top-level wrapper
├── tb/
│   └── adder_tb.v            # Self-checking simulation testbench
├── constraints/
│   └── spartan7_adder.xdc    # Pinout & I/O constraints for XC7S50-CSG324
└── scripts/
    └── build.tcl             # Vivado automated synthesis & bitstream script
```

## Module Interface (`adder.v`)

### Parameters
| Parameter | Default | Description |
| :--- | :---: | :--- |
| `WIDTH` | `8` | Bit-width of the input operands `a`, `b` and output `sum` |

### Ports
| Port | Direction | Width | Description |
| :--- | :---: | :---: | :--- |
| `a` | `input` | `[WIDTH-1:0]` | First operand |
| `b` | `input` | `[WIDTH-1:0]` | Second operand |
| `cin` | `input` | `1` | Carry-in bit |
| `sum` | `output` | `[WIDTH-1:0]` | Sum output (`a + b + cin`) |
| `cout` | `output` | `1` | Carry-out (overflow) bit |

## Simulation (Icarus Verilog)

```bash
iverilog -o sim.vvp src/adder.v tb/adder_tb.v
vvp sim.vvp
```

Optional waveform inspection:
```bash
gtkwave adder_tb.vcd
```

## Building for Spartan-7 (Xilinx Vivado)

Run the automated Tcl build script from the repository root to synthesize, place, route, and generate `build/top_adder.bit`:

```bash
vivado -mode batch -source scripts/build.tcl
```

## License
This project is open-source and available under the [MIT License](LICENSE).
