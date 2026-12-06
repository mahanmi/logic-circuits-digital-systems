# EX8 – Multi-digit 7-segment display

**Goal.** Drive the board's 4-digit 7-segment display. The four digits share one set of segment lines, so only one digit can be lit at a time; the designs time-multiplex the digits fast enough to look steady.

**Pins.** `constraints/constraint_extended.xdc` (`Dip`, `Push_button`, `LED`, `dig`, segments, `dp`). That file has no clock pin, so the clock constraint is not part of this repository.

## What is here (`src/`)

Each file defines its own `top_module` (use one at a time) and reuses the same `Hex_to_7_seg` decoder.

| File | Design |
|---|---|
| `first.v` | A 4-bit DIP value shown as a hex digit with all four digits enabled. |
| `second.v` | Steps through the digits of my student ID, one every 25,000,000 clocks, toggling `LED[0]` on each step. |
| `third.v` | Multiplexed display (digit changes every 250,000 clocks) showing a fixed 4-character pattern, `b00b`. |
| `fourth.v` | Moves the active digit position every 50,000,000 clocks with a constant value of 4. |
| `fifth.v` | Scrolling display of the student ID: a 4-digit window shifts one position every 50,000,000 clocks, using a reusable `Char_raghami` multiplexing module. |
| `sixth.v` | 4-digit decimal counter. `Push_button[0]` loads the 8-bit DIP value (converted to decimal), `Push_button[1]` pauses/resumes and switches count direction; counting uses a divided clock produced by `Clocking_wizard`. The decimal point toggles on a carry out of the lowest digit when counting up. |

## Build / run
Standalone Vivado top modules; no testbenches included, and the clock frequency is not recorded in the files, so the real-time speeds depend on the board clock.

## Open questions
- Which clock frequency should I document?
