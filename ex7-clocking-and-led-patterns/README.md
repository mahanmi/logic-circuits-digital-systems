# EX7 – Clock division and LED patterns

**Goal.** Practise clocked (sequential) Verilog on the board: dividing the input clock, running LED patterns, and responding to push buttons.

**Pins.** `constraints/constraint.xdc` maps `button[3:0]` and `LED[4:0]`. It has no clock pin, so the clock constraint is not part of this repository. The board's clock frequency is not recorded in the files.

## What is here (`src/`)

| File | Design |
|---|---|
| `1st.v` | Toggles one LED on every rising clock edge. |
| `2nd.v` | A counter that toggles an LED every time it reaches 10 – a simple divide-and-blink. |
| `freq_converter.v` | Clock divider: the 2-bit `mode` selects one of four toggle thresholds (12,500,000 / 8,333,333 / 6,250,000 / 5,000,000 cycles). |
| `3rd.v` | 5-LED fill-and-empty bar pattern that advances on a counter. A `speed` register, changed with the buttons, selects the step threshold; `button[0]` resets it. |
| `mini.v` | Mini game: `frequency_converter` (same idea as `freq_converter.v`, parameters named 4/6/8/10 Hz) plus `minigame`. A single LED sweeps across five LEDs; pressing the button while the centre LED is lit raises the level (`mode`), a miss resets to level 0, and clearing the last level lights all LEDs. |
| `minigame.v` | A standalone version of the game module with an explicit state register and a separate button-handling block. |

## Build / run
Standalone Vivado modules. Add a clock pin constraint for your board before implementing. No testbenches are included.

## Open questions
- `3rd.v` declares `frequency` as a single bit while assigning large values to it, so the speed thresholds look truncated. Is this the version that ran on the board?
- Which of `mini.v` / `minigame.v` is the final version?
- Is the clock frequency worth documenting here?
