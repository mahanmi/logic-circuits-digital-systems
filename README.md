# Logic Circuits & Digital Systems (with Lab) (25-743)

| | |
|---|---|
| **University** | Sharif University of Technology |
| **Department** | Electrical Engineering |
| **Course no.** | 25-743 |
| **Semester** | Fall 2024–2025 |
| **Instructor** | Mehdi Shabany |
| **Student** | Mahan Majlesi (402170516) |

## About the course

An introduction to combinational and sequential logic design, with a hands-on lab that moves from gate-level circuits to Verilog designs running on an FPGA board. This repository collects the Verilog work I wrote for the FPGA part of the lab.

## Projects

| Folder | Goal |
|---|---|
| [ex3-basic-logic](ex3-basic-logic/) | First Verilog exercises on the board: adders, a priority encoder, and a few bonus items (small multiplier, mini ALU). |
| [ex4-combinational-design](ex4-combinational-design/) | Combinational designs: hex-to-7-segment decoding, ripple-carry adders, signed add/subtract, and Hamming-code encode/decode with error injection. |
| [ex7-clocking-and-led-patterns](ex7-clocking-and-led-patterns/) | Sequential logic with LEDs: clock division, a speed-adjustable LED pattern, and a reaction-style mini game. |
| [ex8-seven-segment-display](ex8-seven-segment-display/) | Driving a 4-digit multiplexed 7-segment display: static digits, scrolling text, and a loadable up/down counter. |
| [project-fsm-pattern-detector](project-fsm-pattern-detector/) | A small shift-register-based serial pattern detector. |

`constraints/` holds the Vivado XDC pin files shared by the exercises.

## Tools and technologies

- Verilog HDL
- Xilinx Vivado (XDC pin/IO constraints)
- Xilinx Zynq-7000 FPGA lab board with an extension board (DIP switches, push buttons, LEDs, 4-digit 7-segment display)
- Icarus Verilog, used only for the syntax check described below

## Status

Designs target the lab board (pin constraints are in `constraints/`). This repository does not contain testbenches or simulation results. As a sanity check, I ran `iverilog -g2012` on every file individually: all parse except `ex3-basic-logic/src/fourth.v`, `ex3-basic-logic/src/pointy.v` and `ex3-basic-logic/src/bonus/4bit-m.v`, which are unfinished (see the exercise README). Parsing is not functional verification.

## Note

This repository contains only my own work. Lab manuals, slides and other course materials are not included.
