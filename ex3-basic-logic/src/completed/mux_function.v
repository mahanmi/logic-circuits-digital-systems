`timescale 1ns/1ps

// Added later while preparing this repo (original fourth.v does not parse and implements a different function).
// Manual part 4: F = C*A*B + C*(A + B), built only from ?: (2-to-1 multiplexer) assignments.
// Assumed mapping: A = button[0], B = button[1], C = button[2]; result on LED[0].
// F = C ? (A ? 1 : B) : 0
module mux_function (
  input wire [3:0] button,
  output wire [4:0] LED
);

wire a = button[0];
wire b = button[1];
wire c = button[2];

wire inner = a ? 1'b1 : b;
assign LED[0] = c ? inner : 1'b0;
assign LED[4:1] = 4'b0000;

endmodule
