`timescale 1ns/1ps

// Added later while preparing this repo (not part of the original coursework); written against the lab manual's module templates.
// Board clock: 50 MHz (PL oscillator, pin U18).
// Manual part 2.2 / pre-lab Q4: LEDs flow in from one side and out the other (10 states, figure 3-6),
// one state change per STEP clocks (25,000,000 = 2 Hz). button1 halves the speed, button2 doubles it.
// Board buttons are active-low. No debouncing; speed is limited to STEP/16 .. STEP*16.
// (src/3rd.v is the original attempt: its pattern runs mirrored and its frequency register is 1 bit wide.)
module LED_flow #(
  parameter STEP = 25_000_000
) (
  input wire clk,
  input wire button1,
  input wire button2,
  output reg [4:0] LED
);
  reg [31:0] period = STEP;
  reg [31:0] cnt = 0;
  reg [3:0] idx = 0;
  reg [2:0] s1 = 3'b111, s2 = 3'b111;   // synchroniser + edge-detect chains

  wire press1 = s1[2] & ~s1[1];
  wire press2 = s2[2] & ~s2[1];

  always @(posedge clk) begin
    s1 <= {s1[1:0], button1};
    s2 <= {s2[1:0], button2};

    if (press2) begin
      if (period > (STEP >> 4)) period <= period >> 1;
    end else if (press1) begin
      if (period < (STEP << 4)) period <= period << 1;
    end

    if (cnt >= period - 1) begin
      cnt <= 0;
      idx <= (idx == 9) ? 0 : idx + 1;
    end else begin
      cnt <= cnt + 1;
    end
  end

  always @(*) begin
    case (idx)
      0: LED = 5'b10000;
      1: LED = 5'b11000;
      2: LED = 5'b11100;
      3: LED = 5'b11110;
      4: LED = 5'b11111;
      5: LED = 5'b01111;
      6: LED = 5'b00111;
      7: LED = 5'b00011;
      8: LED = 5'b00001;
      default: LED = 5'b00000;
    endcase
  end
endmodule
