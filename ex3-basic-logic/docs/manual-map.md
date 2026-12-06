# EX3 ↔ lab manual, experiment 3 (first Verilog designs on the FPGA board)

The manual is the 1405 edition; my folder follows the Fall 2024 numbering. Descriptions below are paraphrased.
Each part is implemented with the board's four push buttons as inputs and the LEDs as outputs (buttons read 0 when pressed).

| Manual part | What it asks | Code | Status |
|---|---|---|---|
| 1 – first Vivado project | Describe a given gate circuit with continuous assignments only: `LED[1] = (b0 OR b1) XOR (b2 AND b3)`, `LED[0] = b2 AND b3`; then simulate, synthesise, implement and test on the board. | `src/first.v` | Was an empty skeleton; completed later. Tested with `tb/tb_ex3.v` |
| 2 – logic function | Implement f = Σ(0,2,4,5,8,10,12,13) without hand-optimising; view the RTL and technology schematics and the post-synthesis netlist; test on the board. | `src/completed/sop_function.v` | Added later (no original). Input-to-A..D mapping is my assumption. Schematic/netlist inspection is a tool step, nothing to store |
| 3 – full adder | Write a one-bit half adder, instantiate two of them to build a full adder, simulate, test on the board; repeat using Vivado's block design. | `src/second.v` (`full_adder` + `half_adder`) | Original, parses. Block-design variant is a GUI step with no source file |
| 4 – multiplexer logic | Implement F = CAB + C(A+B) using only `?:` multiplexer assignments; look at the RTL schematic; test on the board. | `src/completed/mux_function.v` | Added later. Original `src/fourth.v` implements a different function and does not parse (`assign wire`) |
| 5 – priority encoder | Four keys numbered 1–4; show the largest pressed number on LEDs (3 bits, since 4 = 100). | `src/completed/priority_encoder.v` | Added later. Original `src/fifth.v` uses a 2-bit code 0–3, so "no key" and "key 1" look alike |
| Report | Note schematic observations, then write a 1–2 page summary of what was learned and feedback on the experiment. | – | Not part of this repo |

## Files with no counterpart in this edition of the manual
`src/pointy.v` (unfinished, does not parse) and `src/bonus/` (`2bit-m.v` 2×2 multiplier, `4bit-m.v` unfinished multiplier, `ALU.v` small ALU). They use the DIP-switch / 7-segment board from experiment 4 and look like extra exercises.

## Verification
`tb/tb_ex3.v` checks `first.v` and the three completed files against all 16 input combinations
(`iverilog -g2012 ../src/first.v ../src/completed/*.v tb_ex3.v`). Not synthesised or run on a board.
