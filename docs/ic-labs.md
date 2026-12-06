# Breadboard (IC) labs: experiments 1, 2 and 5

These labs were done on a breadboard with TTL ICs, so no source files exist for them. No schematics, measurements or photos are kept in this repository; the summary below describes what each lab specifies (paraphrased from the 1405 manual). The final report in [`report/`](../report/) has the longer version.

| Exp. | Topic | ICs / equipment | What the lab covers |
|---|---|---|---|
| 1 | Logic gates and simple combinational circuits | 7404 (NOT), 7408 (AND), 7432 (OR), 7486 (XOR), 7400 (NAND); LEDs with 220 Ω; multimeter, oscilloscope, function generator, 5 V supply | Instruments; inverter behaviour and its voltage transfer curve (5 kΩ potentiometer) compared with the datasheet; truth tables of an AND gate and of a small circuit built from NOT/AND/OR; an XOR-based two-output circuit; minimising f = Σ(0,2,4,5,8,10,12,13) for a NAND-only build (cost = gate count); optional 5-inverter ring oscillator to estimate propagation delay |
| 2 | BCD-to-7-segment decoding and a 4-bit adder | 74LS48/7448 decoder, common-cathode 7-segment displays, 7408/7486/7432 or a 4-bit adder module | All input codes on the decoder; ripple-blanking RBI/RBO, blanking BI and lamp-test LT pins; a 2-digit display that blanks the leading zero; a 4-bit full adder from gates, with the result on a display |
| 5 | Latches, flip-flops, counters, shift registers | 7402 (NOR), 7408, 74LS74, 74LS161, 74LS164, 74LS148; 10 kHz clock | SR latch from NOR gates, gated SR, D latch, negative-edge D flip-flop from two latches, the x/y clock-derived signals with a 74LS74; 74LS161 counters (0–11 with hold and load, BCD counter on a 7-segment); a 1-to-7 counter from a 74LS164 ring plus a 74LS148 encoder |

Worked example derived for the report (not from lab records): f = Σ(0,2,4,5,8,10,12,13) simplifies to B'D' + BC' (A is a don't-care). NAND-only that is three inverters plus three NAND gates (six gates, two 7400 chips). The same function is implemented on the FPGA in `ex3-basic-logic/src/completed/sop_function.v`.
