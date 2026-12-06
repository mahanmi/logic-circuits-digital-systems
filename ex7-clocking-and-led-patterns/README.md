# EX7 – Clock division and LED patterns

**Goal.** Practise clocked Verilog on the board (50 MHz PL clock): blink an LED, run an LED pattern with speed buttons, divide the clock, and build a small FSM game. Corresponds to experiment 6 of the lab manual; see [docs/manual-map.md](docs/manual-map.md) for the part-by-part mapping.

**Pins.** `constraints/constraint.xdc` (`button[3:0]`, `LED[4:0]`) and `constraints/clock.xdc` (clock on U18).

## Layout
- `src/` – my original files.
- `src/completed/` – corrected / missing parts added later to match the manual (not part of the original coursework): `LEDBlinkPL.v`, `LED_flow.v`, `freq_converter.v`, `miniGame.v` (+ `mini_game_top`).
- `tb/tb_ex7.v` – self-checking test of the completed files.

## Original files
| File | Design |
|---|---|
| `1st.v` | Toggles an LED on every clock edge |
| `2nd.v` | Counter that toggles an LED at 10 (the simulation-sized version of the 2-second blink) |
| `3rd.v` | 5-LED pattern with speed buttons; pattern is mirrored vs. the manual and the `frequency` register is 1 bit wide – see the mapping document |
| `freq_converter.v` | Clock divider with four modes; thresholds are for a 100 MHz clock, not 50 MHz |
| `mini.v` | `frequency_converter` plus `minigame`: sweep a LED, press while the centre LED is lit to raise the level |

`minigame.v` (an earlier variant of the game) was removed because `mini.v` is the more correct of the two; the reasons are in the mapping document.

## Build / simulate
```
cd tb
iverilog -g2012 -o out ../src/completed/*.v tb_ex7.v && vvp out
```
For the board, use `mini_game_top` (or `LED_flow`, `LEDBlinkPL`) as the top module with the XDC files above. Nothing was run on a board for this repository.
