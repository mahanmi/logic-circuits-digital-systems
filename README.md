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
| [ex3-basic-logic](ex3-basic-logic/) | First Verilog exercises on the board: gate circuit, logic function, adders, multiplexer logic, priority encoder, plus bonus items. |
| [ex4-combinational-design](ex4-combinational-design/) | Combinational designs: hex-to-7-segment decoding, ripple-carry adders, signed add/subtract, and Hamming-code encode/decode with error injection. |
| [ex7-clocking-and-led-patterns](ex7-clocking-and-led-patterns/) | Sequential logic with LEDs: clock division, a speed-adjustable LED pattern, and a reaction-style mini game. |
| [ex8-seven-segment-display](ex8-seven-segment-display/) | Driving a 4-digit multiplexed 7-segment display: static digits, scrolling text, and a loadable up/down counter. |

`constraints/` holds the Vivado XDC pin files shared by the exercises. [docs/course-map.md](docs/course-map.md) maps every lab-manual experiment to the code here (including the ones with no code).

## Tools and technologies

- Verilog HDL
- Xilinx Vivado (XDC pin/IO constraints)
- Xilinx Zynq-7000 lab board (AXPZ7010, 50 MHz PL clock) with an extension board (DIP switches, push buttons, LEDs, 4-digit 7-segment display)
- Icarus Verilog (simulation of the testbenches in `tb/`)

## Status

Each exercise folder has a `docs/manual-map.md` that links every code file to the lab-manual part it belongs to and lists deviations. Files in `src/` are my original work, with one exception noted in `ex3-basic-logic`. Files in `src/completed/` (and the matching `tb/` testbenches, `constraints/clock.xdc`) were **added later while preparing this repository** to cover manual parts that had no working code; they are marked as such in their headers. The added code is simulated with Icarus Verilog (`iverilog -g2012`) only; nothing has been re-synthesised or run on a board for this repository. Three original files (`ex3-basic-logic/src/fourth.v`, `pointy.v`, `bonus/4bit-m.v`) do not parse.

## Note

This repository contains only my own coursework and the clearly marked additions above. Lab manuals, slides and other course materials are not included.
