# EX4 – Combinational design on the FPGA

**Goal.** Design and test combinational circuits on the board using the DIP switches as inputs and the LEDs / 4-digit 7-segment display as outputs. Corresponds to experiment 4 of the lab manual; see [docs/manual-map.md](docs/manual-map.md) for the part-by-part mapping and the deviations I found.

**Pins.** `constraints/constraint_extended.xdc` (`Dip`, `Push_button`, `LED[9:0]`, `dig[3:0]`, segments `a`–`g`, `dp`). `sixth.v` and `seventh.v` also use `button[3:0]` from `constraints/constraint.xdc`.

Every file defines its own `top_module` (use one at a time) and uses the lab-provided `Hex_to_7_seg` decoder (hex 0–F, active-low segments).

| File | Design |
|---|---|
| `src/first.v` | 4-bit DIP value as a hex digit on digit 0 |
| `src/hex_to_7seg.v` | The decoder plus a tiny test top (not verified) |
| `src/second.v` | 3-bit ripple-carry adder from `full_adder` → `half_adder`; `{cout, sum}` on digit 3 |
| `src/third.v` | 4-bit signed add/subtract (`Push_button[1]` selects subtract), overflow on `LED[0]`, sign-magnitude result with the sign on the decimal point |
| `src/fourth.v` | Hamming(7,4) encoder: `Dip[3:0]` → code word on `LED[6:0]` |
| `src/fifth.v` | Hamming(7,4) decoder: syndrome (error position) on the display, corrected data on `LED[3:0]` |
| `src/sixth.v` | Encoder → noisy channel (3 DIP switches + 4 buttons XORed in) → decoder |
| `src/seventh.v` | 8-bit extension with an overall parity bit; a detected double error shows `E` and lights all data LEDs |

## Verification
`tb/` has exhaustive self-checking tests for the encoder (`fourth.v`) and decoder (`fifth.v`, all single-bit errors):
```
cd tb
iverilog -g2012 -o out ../src/fourth.v tb_hamming_encoder.v && vvp out
iverilog -g2012 -o out ../src/fifth.v  tb_hamming_decoder.v && vvp out
```
The other files are not covered by a testbench and nothing was re-synthesised. Known deviations from the manual (sign on LED 10, digit select of `fifth.v`, `E` on one digit only, multiple drivers of `dig` in `seventh.v`) are listed in the mapping document.
