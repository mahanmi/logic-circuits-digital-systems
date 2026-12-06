# EX8 – Multi-digit 7-segment display

**Goal.** Drive the board's 4-digit 7-segment display. The digits share one set of segment lines, so the designs time-multiplex them fast enough to look steady. Corresponds to experiment 7 of the lab manual; see [docs/manual-map.md](docs/manual-map.md) for the part-by-part mapping.

**Pins.** `constraints/constraint_extended.xdc` and `constraints/clock.xdc` (50 MHz clock on U18).

Each original file defines its own `top_module` (use one at a time) and reuses the lab-provided `Hex_to_7_seg` decoder.

| File | Design |
|---|---|
| `src/first.v` | 4-bit DIP value as a hex digit with all four digits enabled |
| `src/second.v` | Steps through my student ID, one digit every 0.5 s (25 M clocks), toggling `LED[0]` |
| `src/third.v` | Multiplexed display (5 ms per digit) showing `b00b` |
| `src/fourth.v` | Moves the active digit position every second with a constant 4 |
| `src/fifth.v` | Student ID scrolling across a 4-digit window, one step per second, via the `Char_raghami` multiplexer module |
| `src/sixth.v` | 4-digit decimal counter: `Push_button[0]` loads the 8-bit DIP value, `Push_button[1]` pauses/changes direction |
| `src/completed/moving_digit.v` | Added later: the ID's last digit rotates across the four displays (manual part 3.4) |
| `src/completed/timer.v` | Added later: minutes / tens of seconds / seconds / tenths timer built from `clocking_wizard`, `counter` and `seg_mux` as the manual describes (needs `src/completed/Hex_to_7_seg.v`) |

## Build / simulate
```
cd tb
iverilog -g2012 -o out ../src/completed/*.v tb_timer.v && vvp out
iverilog -g2012 -o out ../src/completed/Hex_to_7_seg.v ../src/completed/moving_digit.v tb_moving_digit.v && vvp out
```
For the board, use `timer_top` with the XDC files above. Only the added timer and moving digit are simulated; nothing was run on a board for this repository.
