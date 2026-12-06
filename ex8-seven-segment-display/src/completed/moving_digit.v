`timescale 1ns/1ps

// Added later while preparing this repo (not part of the original coursework).
// Manual part 3.4 (moving digit): one digit of the student ID (the last one, 6) starts on the right-most 7-segment and
// moves one position every STEP clocks (1 s at 50 MHz), wrapping around. dig[0] is the right-most digit, so moving
// left means dig goes 0001 -> 0010 -> 0100 -> 1000 -> 0001. Only one digit is lit at a time, so no multiplexing is needed.
// The manual's wording for the direction is ambiguous to me; set MOVE_LEFT = 0 to move right instead.
// Needs Hex_to_7_seg.v from this folder. dig is active-high, segments are active-low.
module moving_digit #(
  parameter STEP = 50_000_000,
  parameter DIGIT = 4'd6,
  parameter MOVE_LEFT = 1
) (
  input wire clk,
  output wire [3:0] dig,
  output wire a, b, c, d, e, f, g,
  output wire dp
);
  reg [31:0] count = 0;
  reg [1:0] pos = 0;

  always @(posedge clk) begin
    if (count == STEP - 1) begin
      count <= 0;
      pos <= MOVE_LEFT ? pos + 2'd1 : pos - 2'd1;
    end else begin
      count <= count + 1;
    end
  end

  assign dig = 4'b0001 << pos;
  assign dp = 1'b1;
  Hex_to_7_seg decoder (.Hex(DIGIT), .a(a), .b(b), .c(c), .d(d), .e(e), .f(f), .g(g));
endmodule
