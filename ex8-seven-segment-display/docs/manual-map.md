# EX8 ↔ lab manual, experiment 7 (multi-digit 7-segment controller)

My folder `EX8` follows the Fall 2024 numbering; its content corresponds to experiment 7 of the 1405 manual (paraphrased below).
The four digits share the segment lines, so a state machine switches the active digit quickly (a few ms per digit) and persistence of vision does the rest. Board clock: 50 MHz.

| Manual part | What it asks | Code | Notes |
|---|---|---|---|
| 3.1 | Show a four-digit number whose digits are all equal. | `src/first.v` | Matches (one DIP value on all four digits, no multiplexing needed) |
| 3.2 | Show my student ID one digit at a time, left to right, each long enough to read, looping forever. | `src/second.v` | Steps through the ID every 0.5 s. After the last digit it shows "E" for a few seconds before restarting because `digit <= 0` is overridden by `digit <= digit + 1` |
| 3.3 | Show a fixed four-digit number with different digits. | `src/third.v` | Shows `b00b` with multiplexing |
| 3.4 | A single digit (from the ID) appears on the right-most display and then moves along the displays. | `src/fourth.v`, `src/completed/moving_digit.v` | `fourth.v` moves the active position every second but with a constant 4. `moving_digit.v` (added later) rotates the ID's last digit, 6, across the displays; the direction in the manual is ambiguous to me, so it is a parameter (default: toward the left, wrapping) |
| 3.5 | Show the student ID scrolling across all four digits (a four-digit window moving along the ID), forever. | `src/fifth.v` | Window advances every second. With `dig[0]` the right-most digit (confirmed on my board), each window is shown reversed (e.g. the first reads 1204 instead of 4021), so the ID digits appear mirrored |
| 3.6 | Timer: right to left tenths, seconds, tens of seconds, minutes. Build a `clocking_wizard` (10 Hz clock), a `counter` module (input N, enable, done) and chain four counters like a BCD counter. | `src/sixth.v`, `src/completed/timer.v` | `sixth.v` is a different design (decimal up/down counter loaded from the DIP switches, pause button). `timer.v` follows the manual's module structure. |
| Report | 1–2 page summary and feedback. | – | Not part of this repo |

`Char_raghami` (in `fifth.v`/`sixth.v`) is my digit-multiplexing module; `Hex_to_7_seg` is the lab-provided decoder, unchanged.
`dig[0]` is the right-most digit (confirmed). Assumptions used by the added files: `dig` is active-high and segments are active-low (as in the original files).

## Verification
`tb/tb_timer.v` runs the completed timer with a fast clock through the 9:59.9 → 0:00.0 wrap and checks every multiplexed digit; `tb/tb_moving_digit.v` checks the digit rotation in both directions:
`iverilog -g2012 -o out ../src/completed/*.v tb_timer.v && vvp out`, and
`iverilog -g2012 -o out ../src/completed/Hex_to_7_seg.v ../src/completed/moving_digit.v tb_moving_digit.v && vvp out`. The original files were not simulated. Nothing was run on a board.
