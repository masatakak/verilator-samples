# Verilator Study Examples

Two progressively more complex examples to learn how Verilator works.

## Prerequisites

```bash
sudo apt install verilator gtkwave   # Debian/Ubuntu
# or
sudo dnf install verilator gtkwave   # Fedora
```

Verify:
```bash
verilator --version
```

---

## File Structure

```
.
├── adder.sv          # Example 1: Combinational adder (Verilog)
├── tb_adder.cpp      # Example 1: C++ testbench
├── counter.sv        # Example 2: Sequential counter (Verilog)
├── tb_counter.cpp    # Example 2: C++ testbench (with VCD output)
└── Makefile
```

---

## Example 1 — Combinational Adder

**What you learn:**
- How Verilator compiles a Verilog module into C++ headers
- How to instantiate `V<module>` in C++
- How to drive inputs, call `eval()`, and read outputs
- The basic simulation loop (no clock needed for combinational logic)

```bash
make adder
```

Expected output:
```
=== Adder Testbench ===
  a=0 b=0 -> sum=0 carry=0  [PASS]
  a=1 b=2 -> sum=3 carry=0  [PASS]
  ...
Result: 7 passed, 0 failed.
```

---

## Example 2 — Synchronous Counter

**What you learn:**
- How to generate a clock signal manually (toggle `clk` in C++)
- Synchronous reset sequence
- How to dump VCD waveforms with `VerilatedVcdC`
- Using `vluint64_t` as a simulation timestamp

```bash
make counter
```

View the waveform:
```bash
make wave        # opens gtkwave with counter.vcd
```

---

## How Verilator Works (Quick Reference)

```
adder.sv  ──►  verilator  ──►  obj_dir/Vadder.h   (C++ model)
                               obj_dir/Vadder.cpp
                               obj_dir/sim_adder   (linked binary)
```

1. **Verilator reads** the `.sv` file and generates C++ in `obj_dir/`
2. **Your testbench** (`tb_*.cpp`) `#include`s the generated header
3. **You control time** by toggling `clk` and calling `dut->eval()`
4. `dut->final()` must be called before deleting the model

### Important Verilator Flags

| Flag | Purpose |
|------|---------|
| `--cc` | Output C++ (not SystemC) |
| `--exe` | Include testbench in the build |
| `--build` | Auto-run make after translation |
| `--trace` | Enable VCD waveform support |
| `-Wall` | Enable all Verilator lint warnings |
| `-sv` | Enable SystemVerilog features |

---

## Next Steps to Explore

- Add parameters: change `WIDTH` at compile time with `-GWIDTH=16`
- Try `--assert` flag to enable SystemVerilog assertions
- Explore `VerilatedFst` for FST format (smaller than VCD)
- Try a simple FSM (finite state machine) as the next design
