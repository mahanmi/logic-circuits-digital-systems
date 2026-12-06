`timescale 1ns/1ps

// Added later while preparing this repo (original fifth.v uses a 2-bit code, 0..3, and cannot tell "none" from "button 1").
// Manual part 5: four keys numbered 1..4 (button[0]..button[3]); LED[2:0] shows the largest pressed number, 0 if none.
// Board buttons read 0 when pressed, so they are inverted first.
module priority_encoder (
  input wire [3:0] button,
  output wire [4:0] LED
);

wire [3:0] pressed = ~button;
reg [2:0] number;

always @(*) begin
  if (pressed[3])      number = 3'd4;
  else if (pressed[2]) number = 3'd3;
  else if (pressed[1]) number = 3'd2;
  else if (pressed[0]) number = 3'd1;
  else                 number = 3'd0;
end

assign LED = {2'b00, number};

endmodule
