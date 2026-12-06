# EX3 – Basic logic on the FPGA board

**Goal.** First Verilog exercises on the lab board: build small combinational circuits from the on-board push buttons (active-low, so the code inverts them) and show results on LEDs or the 7-segment display.

**Pins.** `constraints/constraint.xdc` maps `button[3:0]` and `LED[4:0]`. The bonus files use the DIP-switch / 7-segment ports from `constraints/constraint_extended.xdc`.

## What is here (`src/`)

| File | What it does | Status |
|---|---|---|
| `first.v` | Module `aval`: port list and a few `reg` declarations only. | Empty skeleton |
| `second.v` | Full adder built from two `half_adder` instances; inputs from buttons 0–2, sum on `led[0]`/`led[1]`, carry on `led[3]`. | Parses |
| `fourth.v` | Module `chahar`: a 3-input function (`f = c ? (a ? b : 0) : (a ? 0 : ~b)`) driven to `led[3:0]`. | Does not parse (`assign wire` syntax) |
| `fifth.v` | Module `panj`: 4-input priority encoder (button 3 highest) producing a 2-bit code on `led[1:0]`. | Parses |
| `pointy.v` | Module `pointy`: started a 4-bit output driven by conditions on the buttons. | Unfinished (`else if()` has no condition) |
| `bonus/2bit-m.v` | 2-bit × 2-bit multiplier (case tables) with the product shown in hex on digit 0. | Parses |
| `bonus/4bit-m.v` | Attempt at a 4-bit multiplier by repeated addition. | Does not parse |
| `bonus/ALU.v` | Mini ALU on two 2-bit operands (`Dip[7:6]`, `Dip[5:4]`): add, OR, AND selected by `Dip[3:0]`; other codes show `E`. Result in hex on digit 0. | Parses |

There is no `third.v` in this exercise.

## Build / run
Add a file and the matching XDC to a Vivado project (each file is a standalone top module). Synthesis and board runs were not re-done for this repository.

## Open questions
- Should the unfinished files (`first.v`, `fourth.v`, `pointy.v`, `bonus/4bit-m.v`) stay in the repo?
