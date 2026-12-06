# Course map: lab manual experiments ↔ this repository

Short, paraphrased overview of the lab manual (1405 edition) so each experiment can be matched with the code here.
Board: Zynq-7000 lab board (AXPZ7010) with an extension board (DIP switches, push buttons, LEDs, 4-digit 7-segment); tools: Vivado, Verilog.

| Exp. | Topic | Where | Status |
|---|---|---|---|
| 1 | Logic gates on a breadboard (TTL ICs, multimeter, function generator) | [ic-labs.md](ic-labs.md) | Breadboard lab; summary only, no code |
| 2 | BCD-to-7-segment decoders (74LS48) and a 4-bit adder with ICs | [ic-labs.md](ic-labs.md) | Breadboard lab; summary only, no code |
| 3 | First Verilog/FPGA designs with Vivado: gate circuit, logic function, adders, multiplexer logic, priority encoder | [ex3-basic-logic](../ex3-basic-logic/docs/manual-map.md) | Parts 1, 2, 4, 5 completed later; part 3 original |
| 4 | Combinational design on the FPGA: 7-segment decoder, adders, signed add/sub, Hamming encoder/decoder, transmission line, double-error detection (bonus) | [ex4-combinational-design](../ex4-combinational-design/docs/manual-map.md) | All parts have original code; a few deviations listed |
| 5 | Flip-flops, counters, shift registers (74LS74, 74LS161, 74LS164, 74LS148 on a breadboard) | [ic-labs.md](ic-labs.md) | Breadboard lab; summary only, no code |
| 6 | Synchronous sequential circuits and clock division: LED blink, LED flow with speed buttons, frequency converter, mini game | [ex7-clocking-and-led-patterns](../ex7-clocking-and-led-patterns/docs/manual-map.md) | Original code plus corrected versions in `src/completed` |
| 7 | Multi-digit 7-segment controller: static and scrolling digits, student ID, timer | [ex8-seven-segment-display](../ex8-seven-segment-display/docs/manual-map.md) | Original code; timer and moving digit added later |
| 8 | Hardware–software co-design on the Zynq (PS generates 64 random bits, PL counts the pattern 0111 and shows the count) | – | Not in this repo |
| 9 (optional) / final project (1403: exp. 10) | BRAM for sequence detection and PS↔PL connection: LED blink, sequence detector, message retrieval | [final-project-bram-ps-pl](../final-project-bram-ps-pl/README.md) | Done as the course project; the PL/PS sources I wrote or changed are in the repo |
| 10 (optional) | Image processing and display over HDMI | – | Not in this repo |

Folder numbering (`ex7`, `ex8`) follows my Fall 2024 folders, which are one behind the 1405 manual from experiment 6 on.

## Pin files
- `constraints/constraint.xdc`: four push buttons and five LEDs (same pins as the manual's table).
- `constraints/constraint_extended.xdc`: DIP switches, two push buttons, ten LEDs and the 7-segment display.
- `constraints/clock.xdc`: 50 MHz PL clock on U18.
