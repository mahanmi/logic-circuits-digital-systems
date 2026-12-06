`timescale 1ns/1ps

// Added later while preparing this repo (no code for this manual part existed).
// Manual part 2: f(A,B,C,D) = sum of minterms (0,2,4,5,8,10,12,13), continuous assignment only.
// Assumed mapping: A = button[3] (MSB) ... D = button[0]; result on LED[0].
module sop_function (
  input wire [3:0] button,
  output wire [4:0] LED
);

// bit i of the mask is 1 when minterm i is part of f
assign LED[0] = 16'h3535 >> {button[3], button[2], button[1], button[0]};
assign LED[4:1] = 4'b0000;

endmodule
