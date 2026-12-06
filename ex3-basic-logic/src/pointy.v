`timescale 1ns/1ps

module pointy (
  input wire [3:0] button,
  output wire [4:0] led
);


reg [3:0]o;

always @(*) begin
  if ((~button[0]&~button[1])|(~button[2]&~button[3])) begin
    o[0]=0;
    o[1]=0;
    o[2]=0;
    o[3]=0;
  end
  else if()
end

endmodule