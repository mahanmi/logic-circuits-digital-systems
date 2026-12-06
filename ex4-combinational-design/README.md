# EX4 – Combinational design on the FPGA

**Goal.** Design, implement and exercise combinational circuits on the board using the DIP switches as inputs and the LEDs / 4-digit 7-segment display as outputs.

**Pins.** `constraints/constraint_extended.xdc` (`Dip`, `Push_button`, `LED[9:0]`, `dig[3:0]`, segments `a`–`g`, `dp`). `sixth.v` and `seventh.v` also use the four `button` inputs, which are mapped in `constraints/constraint.xdc`.

## What is here (`src/`)

Every file defines its own `top_module` (use one at a time). All instantiate the same `Hex_to_7_seg` decoder (hex digits 0–F, active-low segments).

| File | Design |
|---|---|
| `first.v` | 4-bit DIP value shown as a hex digit on digit 0. |
| `hex_to_7seg.v` | The decoder plus a tiny top that feeds it a constant and compares the segment outputs to a pattern on `LED[0]` (a quick self-check; I did not verify it). |
| `second.v` | Unsigned 3-bit ripple-carry adder built from `full_adder` → `half_adder` modules; `{cout, sum}` shown on digit 3. |
| `third.v` | 4-bit signed add/subtract: `Push_button[1]` selects subtraction (two's complement of B), overflow on `LED[0]`, result converted to sign-magnitude with the sign on the decimal point. |
| `fourth.v` | Hamming(7,4) encoder: 4 data bits from `Dip[3:0]` → 7-bit code word on `LED[6:0]`. |
| `fifth.v` | Hamming(7,4) decoder: takes a 7-bit code word from the DIP switches, computes the syndrome (shown on the 7-segment display) and flips the erroneous data bit; corrected data on `LED[3:0]`. |
| `sixth.v` | Encoder → "noisy channel" → decoder. Noise bits come from three DIP switches and the four push buttons, XORed into the code word to inject errors. |
| `seventh.v` | Extended (8-bit) variant with an additional overall parity bit; a single error is corrected, and a detected double error shows `E` on the display with all data LEDs on. |

## Build / run
Standalone Vivado top modules; no testbenches are included, and I did not re-run synthesis for this repository.

## Open questions
- `fourth.v` has a comment `//103 rahimi` (its meaning is not documented). Remove it?
