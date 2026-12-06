`timescale 1ns/1ps

// Added later while preparing this repo (not part of the original coursework); written against the lab manual's module templates.
// Board clock: 50 MHz (PL oscillator, pin U18).
// Manual pre-lab Q3: toggle an LED every 2 s. 2 s at 50 MHz = 100,000,000 clocks, which needs 27 bits.
// src/2nd.v is the same idea with the count shortened to 10 for simulation; here the real value is the default
// and the testbench overrides it.
module LEDBlinkPL #(
  parameter TOGGLE_CYCLES = 100_000_000
) (
  input clk,
  output reg [0:0] LED
);
  reg [26:0] counter = 0;
  initial LED = 0;

  always @(posedge clk) begin
    if (counter == TOGGLE_CYCLES - 1) begin
      counter <= 0;
      LED <= ~LED;
    end else begin
      counter <= counter + 1;
    end
  end
endmodule
