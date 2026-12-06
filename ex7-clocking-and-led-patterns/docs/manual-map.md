# EX7 ↔ lab manual, experiment 6 (synchronous sequential circuits and clock division)

My folder `EX7` follows the Fall 2024 numbering; its content corresponds to experiment 6 of the 1405 manual (paraphrased below).
Board: Zynq lab board, PL clock 50 MHz on pin U18; LEDs on V20, W19, W18, V18, V17; buttons on T10, T11, T15, T14 (active-low).
`constraints/constraint.xdc` has the button/LED pins from the manual's table, `constraints/clock.xdc` adds the clock pin.

| Manual item | What it asks | Code | Notes |
|---|---|---|---|
| Pre-lab 1 | Find the PL clock frequency; how many clocks make 2 s, and how many bits is that? | – | 50 MHz → 100,000,000 clocks → 27 bits |
| Pre-lab 2 / part 1 | Module that toggles an LED on every clock. | `src/1st.v` | Matches |
| Pre-lab 3 / part 1 | `LEDBlinkPL`: toggle an LED every 2 s with a counter; shorten the count to simulate, restore it for synthesis. | `src/2nd.v`, `src/completed/LEDBlinkPL.v` | `2nd.v` is the simulation-sized version (count to 10). The completed file has the real count as a parameter default. |
| Pre-lab 4 / part 2 | `LED_flow`: 5 LEDs flow in from one side and out the other (10 states) at 2 Hz; button1 halves the speed, button2 doubles it. | `src/3rd.v`, `src/completed/LED_flow.v` | `3rd.v`: pattern runs mirrored compared with the manual's figure, `frequency` is declared 1 bit wide so its large constants are truncated, and the constants assume a different clock. Use the completed file. |
| Pre-lab 5 | `freq_converter`: 50 MHz in, `mode` 0–3 → 4, 6, 8, 10 Hz out. | `src/freq_converter.v`, `src/mini.v` (`frequency_converter`), `src/completed/freq_converter.v` | The originals toggle every 12.5 M / 8.33 M / 6.25 M / 5 M clocks, which is 4–10 Hz only for a 100 MHz clock (2–5 Hz at 50 MHz). |
| Pre-lab 6 / part 3 | `miniGame` as an FSM: a lit LED sweeps across; press the button while the middle LED is lit to go to the next of three levels (slow, medium, fast), a miss returns to level 1, finishing level 3 lights all LEDs; uses `freq_converter`. | `src/mini.v`, `src/completed/miniGame.v` | See below |
| Report | 1–2 page summary and feedback. | – | Not part of this repo |

## Game versions
- `src/minigame.v` (removed from the repo) was the less correct of my two versions: it treats `gameReset` as active-high while the board buttons read 0 when pressed (so the game sits in reset), and drives `state` from two `always` blocks.
- `src/mini.v` is closer to the manual (single clocked block, active-low reset, edge-detected button), but it counts four levels, the win pattern is held for one tick only, and the hit test uses the state one tick ahead of the LED actually shown. Its frequency table is for 100 MHz.
- `src/completed/miniGame.v` implements the manual's description (three levels, win held until reset) and `mini_game_top` wires it to `freq_converter`.

## Verification
`tb/tb_ex7.v` checks `src/completed/*` with shortened parameters (pattern order, speed buttons, half-periods for all four modes, the 50 MHz divider values, and a full game including a miss and a win):
`iverilog -g2012 -o out ../src/completed/*.v tb_ex7.v && vvp out`. The original files in `src/` were not simulated; the notes above come from reading them. Nothing was run on a board.
