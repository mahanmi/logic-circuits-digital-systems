# EX3 – Basic logic on the FPGA board

**Goal.** First Verilog designs on the lab board: small combinational circuits driven by the four push buttons (they read 0 when pressed) with results on the LEDs. Corresponds to experiment 3 of the lab manual; see [docs/manual-map.md](docs/manual-map.md) for the part-by-part mapping.

**Pins.** `constraints/constraint.xdc` (`button[3:0]`, `LED[4:0]`). The bonus files use the DIP-switch / 7-segment ports of `constraints/constraint_extended.xdc`.

## Layout
- `src/` – my original files (`first.v` was an empty skeleton and was completed later).
- `src/completed/` – files added later for manual parts that had no working code. Not part of the original coursework.
- `tb/tb_ex3.v` – exhaustive self-checking test for `first.v` and the completed files.
- `docs/manual-map.md` – manual part ↔ code.

## Files
| File | What it does | Status |
|---|---|---|
| `src/first.v` | `aval`: `LED[1] = (b0 | b1) ^ (b2 & b3)`, `LED[0] = b2 & b3` | Completed later, tested |
| `src/second.v` | Full adder from two `half_adder` modules; sum on `led[0]`/`led[1]`, carry on `led[3]` | Parses |
| `src/fourth.v` | `chahar`: a 3-input function on `led[3:0]` | Does not parse (`assign wire`); superseded by `completed/mux_function.v` |
| `src/fifth.v` | `panj`: 4-input priority encoder with a 2-bit code | Parses; superseded by `completed/priority_encoder.v` |
| `src/pointy.v` | Unfinished (`else if()` has no condition) | Does not parse |
| `src/bonus/2bit-m.v` | 2-bit × 2-bit multiplier, product in hex on digit 0 | Parses |
| `src/bonus/4bit-m.v` | Attempt at a repeated-addition multiplier | Does not parse |
| `src/bonus/ALU.v` | Small ALU (add / OR / AND) on two 2-bit operands, result in hex | Parses |
| `src/completed/sop_function.v` | f = Σ(0,2,4,5,8,10,12,13) | Added later, tested |
| `src/completed/mux_function.v` | F = CAB + C(A+B) with `?:` only | Added later, tested |
| `src/completed/priority_encoder.v` | Largest pressed key (1–4) on 3 LEDs | Added later, tested |

## Build / simulate
```
cd tb
iverilog -g2012 -o out ../src/first.v ../src/completed/*.v tb_ex3.v && vvp out
```
For the board, add one file and `constraints/constraint.xdc` to a Vivado project. Nothing here was re-synthesised for this repository.
