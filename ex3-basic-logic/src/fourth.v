module chahar (
  input wire [3:0] button,
  output wire [4:0] led
);
  
assign wire a = ~button[0];
assign wire b = ~button[1];
assign wire c = ~button[2];

assign wire f = c ? (a?b:0):(a?0:~b);

assign led[0] = f;
assign led[1] = f;
assign led[2] = f;
assign led[3] = f;

endmodule