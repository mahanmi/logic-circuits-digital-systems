# Project – Shift-register pattern detector

**Goal.** A small serial pattern detector written as a clocked module.

**What `src/fsm.v` does.** Module `fsm` takes a serial bit `in_bit` and shifts it into a 10-bit register on each clock (asynchronous active-high `reset` clears it). A `case` on the register then:

- sets `led` for four specific 10-bit patterns (`1010011111`, `1110001101`, `0100011001`, `1011001101`),
- clears `led` for one pattern (`0100001101`),
- sets `led_debug` for every other value.

`led_debug` is not cleared by `reset`.

**Tools.** Verilog. No constraint file for this module is included.

## Open questions
- The assignment text for this project is not in the folder, so the intended patterns and behaviour are not documented here. Can you give me a one-line description?
