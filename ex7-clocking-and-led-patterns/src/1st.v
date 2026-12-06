module top_module (
    input  wire clk,
    output reg  LED
);
  always @(posedge clk) begin
    LED <= ~LED;
  end
endmodule
