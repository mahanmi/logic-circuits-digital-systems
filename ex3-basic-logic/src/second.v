`timescale 1ns/1ps

module full_adder (
  input wire [3:0] button,
  output wire [4:0] led
);

assign x = ~button[0];
assign y = ~button[1];
assign cin = ~button[2];
  
half_adder ha1(x,y,s1,c1);
half_adder ha2(s1,cin,s2,c2);

assign led[0] = s2;
assign led[1] = s2;

assign led[3] = c2 | c1;

endmodule

module half_adder (
  input a,b,
  output s,c
);

assign s = a^b;
assign c = a&b;
  
endmodule