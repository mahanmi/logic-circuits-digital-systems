`timescale 1ns/1ps

// Completed later (original file was an empty skeleton).
// Manual part 1: LED[1] = (b0 | b1) ^ (b2 & b3), LED[0] = b2 & b3, continuous assignments only.
module aval (
  input wire [3:0] button,
  output wire [4:0] led
);

assign led[0] = button[2] & button[3];
assign led[1] = (button[0] | button[1]) ^ (button[2] & button[3]);
assign led[4:2] = 3'b000;

endmodule
