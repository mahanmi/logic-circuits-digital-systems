# EX4 ↔ lab manual, experiment 4 (combinational circuits on the FPGA)

Paraphrased from the 1405 edition. Inputs are the DIP switches / push buttons, outputs are the LEDs and the 4-digit 7-segment display. The provided `Hex_to_7_seg` decoder is used unchanged.

| Manual part | What it asks | Code | Notes |
|---|---|---|---|
| 1 | Show a 4-bit DIP value as a hex digit (A–F for 10–15) on digit 0 by instantiating the provided decoder. | `src/first.v`; `src/hex_to_7seg.v` (decoder + a tiny test top) | Matches |
| 2 | 3-bit unsigned adder from half/full adders (A = Dip3–1, B = Dip6–4, carry-in = Dip7); show the 4-bit result as hex on digit 3. | `src/second.v` | Matches |
| 3 | 4-bit signed adder/subtractor (carry-in tied to 0, op from push button 1), overflow detection; on overflow light LED 1, otherwise show the result as sign-magnitude on digit 0 with the sign on LED 10. | `src/third.v` | Differs: sign is shown on the decimal point instead of LED 10 |
| 4 | Hamming(7,4) encoder: Dip4–1 → 7-bit code on LED7–1; compare with the given table for all 16 inputs. | `src/fourth.v` | Matches the textbook parity equations (tested exhaustively, `tb/tb_hamming_encoder.v`) |
| 5 | Decoder: 7 received bits on Dip7–1; correct a single flipped bit, show the 4 data bits on LED4–1 and the faulty bit's position (0 = none) on digit 0. | `src/fifth.v` | Corrected data and displayed position verified for every data value and every single-bit error (`tb/tb_hamming_decoder.v`). Differs: the `dig` output is never driven, so the digit select is undefined; the manual wants digit 0 |
| 6 | Transmission line: XOR the encoder output with 7 "noise" bits ({Dip5, Dip6, Dip7, Key0–Key3}; the keys are active-low and must be inverted), feed the decoder, show data on LED4–1 and the faulty bit number on digit 0. | `src/sixth.v` | Encoder, noise XOR and decoder are in one file instead of three modules; noise wiring and key inversion match |
| 7 (bonus) | Detect two errors too: no error → data + 0; one error → corrected data + its position; two errors → "E" (hex 14) on digits 0 and 1 and all data LEDs on. | `src/seventh.v` | Extended (8-bit) Hamming with an overall parity bit. Differs: "E" is shown on digit 0 only, and `dig` is assigned in both `top_module` and `decoder` (multiple drivers, Vivado would reject it) |
| Report | Answer: why accept 3 extra parity bits; how Hamming can detect two errors but not locate them; plus a 1–2 page summary. | – | Not part of this repo |

## Verification
```
iverilog -g2012 -o out src/fourth.v tb/tb_hamming_encoder.v && vvp out
iverilog -g2012 -o out src/fifth.v  tb/tb_hamming_decoder.v && vvp out
```
Run from `tb/` with `../src/...` paths. Parts 1–3, 6 and 7 are not covered by a testbench; nothing here was re-synthesised.
