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
| [Exp. 1 – logic gates (ICs)](docs/ic-labs.md) | Breadboard lab with 7404/7408/7432/7486/7400: gate characteristics, truth tables, a NAND-only design. No code. |
| [Exp. 2 – decoders and adder (ICs)](docs/ic-labs.md) | Breadboard lab: BCD-to-7-segment decoding with 74LS48 (blanking, 2-digit display) and a 4-bit full adder from gates. No code. |
| [ex3-basic-logic](ex3-basic-logic/) | First Verilog exercises on the board: gate circuit, logic function, adders, multiplexer logic, priority encoder, plus bonus items. |
| [ex4-combinational-design](ex4-combinational-design/) | Combinational designs: hex-to-7-segment decoding, ripple-carry adders, signed add/subtract, and Hamming-code encode/decode with error injection. |
| [Exp. 5 – flip-flops and counters (ICs)](docs/ic-labs.md) | Breadboard lab: latches, edge-triggered flip-flop, 74LS161 counters, 74LS164 shift register with 74LS148 encoder. No code. |
| [ex7-clocking-and-led-patterns](ex7-clocking-and-led-patterns/) | Sequential logic with LEDs: clock division, a speed-adjustable LED pattern, and a reaction-style mini game. |
| [ex8-seven-segment-display](ex8-seven-segment-display/) | Driving a 4-digit multiplexed 7-segment display: static digits, scrolling text, and a loadable up/down counter. |
| [final-project-bram-ps-pl](final-project-bram-ps-pl/) | Course project (team of two): processor (PS) and FPGA fabric (PL) of a Zynq exchange data through a block RAM – LED blink, a 10-bit sequence detector FSM, and a text-message round trip with GPIO notification. |

The first, second and fifth experiments of the course (breadboard labs with TTL ICs: gates, BCD-to-7-segment decoding and a 4-bit adder, latches/flip-flops/counters) have no source code; they are summarised in [docs/ic-labs.md](docs/ic-labs.md). A full write-up of the whole lab path is in the [final report](report/main.pdf) (LaTeX source in `report/`).

`constraints/` holds the Vivado XDC pin files shared by the exercises. [docs/course-map.md](docs/course-map.md) maps every lab-manual experiment to the code here (including the ones with no code).

## Tools and technologies

- Verilog HDL
- Xilinx Vivado and SDK 2019.1 (XDC pin/IO constraints, block designs, bare-metal C on the Zynq PS)
- Xilinx Zynq-7000 lab board (AXPZ7010, 50 MHz PL clock) with an extension board (DIP switches, push buttons, LEDs, 4-digit 7-segment display)
- Icarus Verilog (simulation of the testbenches in `tb/`)

## Status

Each exercise folder has a `docs/manual-map.md` that links every code file to the lab-manual part it belongs to and lists deviations. Files in `src/` are my original work, with one exception noted in `ex3-basic-logic`. Files in `src/completed/` (and the matching `tb/` testbenches, `constraints/clock.xdc`) were **added later while preparing this repository** to cover manual parts that had no working code; they are marked as such in their headers. The added code is simulated with Icarus Verilog (`iverilog -g2012`) only; nothing has been re-synthesised or run on a board for this repository.

## Note

This repository contains only my own coursework (the final project is the work of a team of two; only my team's sources are included) and the clearly marked additions above. Lab manuals, slides and other course materials are not included.
