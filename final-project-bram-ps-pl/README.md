# Final project – PS↔PL communication through BRAM (Zynq)

**Course project of Logic Circuits & Digital Systems (Fall 2024–2025), done in a team of two.** It is the hardware–software co-design experiment of the lab manual (experiment 10 of the 1403 edition; the same material is the optional experiment 9 of the 1405 edition): the ARM processor (PS) writes data into a block RAM, a custom IP in the FPGA fabric (PL) reads it, and the two sides exchange results. Everything ran on the Alinx Zynq-7010 lab board with Vivado/SDK 2019.1 and a 50 MHz fabric clock (`FCLK_CLK0`).

The project was developed and demonstrated in one lab session (bitstreams generated on 6 Feb 2025) and handed in as three Vivado projects plus a short Persian write-up. This folder keeps what I wrote or changed. The course-provided pieces (the `pl_ps_bram_blink` and `pl_ps_bram_interconnect` custom IPs, the PS driver code and templates, the manual) are **not** included.

## What the manual asked for (paraphrased)

| Part | Task |
|---|---|
| 1 – LED blink | Build a block design with the Zynq PS, an AXI BRAM controller, the provided `pl_ps_bram_blink` IP (which reads a block of BRAM words written by the PS and exposes bit 0 as a port `led`) and drive PL `LED1` from it. The PS fills 1000 words with a 1/0 pattern that flips every 100 words; the LED should blink visibly. Then change the PS function so the blink period is 500 ms. |
| 2 – sequence detection | Reuse the design, but let the PS send 200 randomly chosen 10-bit sequences out of five given ones (`1010011111`, `1110001101`, `0100011001`, `1011001101`, `0100001101`). Write a Verilog FSM that reads the bit stream from the IP's `led` port and turns an LED on when it sees the first sequence and off when it sees the fifth. |
| 3 – message transfer | Use the provided `pl_ps_bram_interconnect` IP, which also writes data back to BRAM. The PS stores the text *Digital Systems Lab* (one character per word), the PL reads it, passes it to a destination address and raises `write_end`, which reaches the PS through an AXI GPIO (as an interrupt). Complete the IP's read/write FSM, read the message back on the PS and print it on a serial console (115200 baud). |
| Report | 1–2 page summary and feedback. |

## What I did

| Part | Vivado project (as submitted) | My files | Result |
|---|---|---|---|
| 1 | `project_1` | `part1-led-blink/` – `constraints/const.xdc` (LED on pin V20), `hw/design_1_bd.tcl` (block design), `src/blink.v` (unused attempt, see below) | Bitstream generated; the LED data path worked, but with the provided IP the 1000 words are read in a fraction of a millisecond (about three clocks per word), so the toggling was far too fast to see. The PS code is the course's template and is not included. |
| 2 | `project_2` | `part2-sequence-detector/` – `src/fsm.v`, `constraints/const.xdc` (LED on V20, debug LED on W19, reset on button T10), `ps/helloworld.c`, `hw/design_1_bd.tcl`, `tb/tb_fsm.v` | Bitstream generated; the FSM is wired to the IP's `led` output. The PS-side sequence generation did not work as intended (explained below). |
| 3 | `project_3` | `part3-message-retrieval/` – `ip/ram_read_write.patch` (my changes to the provided FSM), `ps/helloworld.c`, `hw/design_1_bd.tcl` | Worked: the message written by the PS was read by the PL, written back, announced through the GPIO and printed on the console. |

All three implemented designs met timing at 50 MHz (worst setup slack between 9.4 and 9.8 ns) and use 1.3–2.0 k LUTs (7–11 % of the device) and 2 block RAM tiles, according to the Vivado reports.

### Part 1 – LED blink
Block design: `processing_system7` → AXI interconnect → (`pl_ps_bram_blink` register interface, `axi_bram_ctrl`); the IP and the BRAM controller are the two ports of one block RAM; `pl_ps_bram_blink.led` is a top-level port constrained to LED1. The PS writes 1000 words (1 or 0, flipping every 100 words), then programs length, start address and the start register of the IP.

`src/blink.v` is an attempt to slow the output down: it captures the 1000 bits into a buffer and replays one bit per ~5 M clocks. It was not instantiated in the final block design and, as written, cannot work: the replay counter `counter2` is never incremented and `counter` is driven from two `always` blocks. I kept it as part of the history of the attempt.

### Part 2 – sequence detector
`fsm.v` keeps a 10-bit shift register (each new bit enters at the MSB). With the register compared against the five pattern literals it sets `led` for the first four patterns, clears it for the fifth and sets `led_debug` for any other value; reset is synchronous and active-high.

`tb/tb_fsm.v` sends each pattern into the module (iverilog): when a pattern is sent LSB first, `led` ends up on for sequences 1–4 and off for 5, as the code describes. Sent in the order the string is written (first character first, which is how the PS code stores it) the match fails, because the shift register holds the pattern reversed – the detector literals and the PS bit order disagree.

Why the PS side misbehaved (found by reading `ps/helloworld.c`, not by re-running it):
- the `switch` over `rand() % 5` has no `break`, so every case falls through to the last one and the data always becomes the fifth sequence;
- the BRAM word index is derived from the byte offset (`i % 10` with `i` stepping by 4), so only every other bit of the sequence is sent (the stream is just `0 0 0 0 1` repeated);
- `srand(time(0))` has no real-time source on the bare-metal PS.

These match what the submitted write-up reports: the PS-generated sequences were wrong, everything else (block design, FSM, LED wiring) was fine.

### Part 3 – message retrieval
The provided IP has a read/write FSM (`IDLE → DECOY → READ_RAM → WRITE_RAM → ADDR_FETCH → … → DONE`) whose `READ_RAM` and `WRITE_RAM` bodies were left empty. My change (`ip/ram_read_write.patch`) latches the low 8 bits of the word read in `READ_RAM` into an 8-bit register and drives them to the data output in `WRITE_RAM`; since the PS stores one character per 32-bit word, a byte copy is all that is needed (the manual describes collecting bits into a shift register). The `write_end` clear in `IDLE` is commented out so the flag stays high until the PS has seen it.

Block design: PS + BRAM controller + `pl_ps_bram_interconnect` (BRAM port B shared with the controller) + AXI GPIO (1 bit input) fed by `write_end`. The submitted `ps/helloworld.c` polls the GPIO input instead of using the interrupt variant of the template (the GPIO interrupt output is disabled in the block design), writes the 19-character message at start address 0, sets the destination address to 1000, starts the transfer, and when `write_end` is high reads the 19 words back from the destination address and prints them.

## Layout
```
final-project-bram-ps-pl/
├─ part1-led-blink/            src/blink.v, constraints/const.xdc, hw/design_1_bd.tcl
├─ part2-sequence-detector/    src/fsm.v, tb/tb_fsm.v, ps/helloworld.c, constraints/const.xdc, hw/design_1_bd.tcl
└─ part3-message-retrieval/    ip/ram_read_write.patch, ps/helloworld.c, hw/design_1_bd.tcl
```
`hw/design_1_bd.tcl` is the Vivado-exported block design; recreating the projects also needs the course-provided IPs, which are not part of this repository.

## Simulation
```
cd part2-sequence-detector/tb
iverilog -g2012 -o out ../src/fsm.v tb_fsm.v && vvp out
```
The hardware parts were built and programmed in Vivado/SDK 2019.1 at the time; nothing was re-run for this repository.
