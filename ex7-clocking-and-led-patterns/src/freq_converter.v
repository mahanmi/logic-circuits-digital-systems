module freq_converter (
    input wire in_clk,
    input wire [1:0] mode,
    output reg out_clk
);

  reg [31:0] count;
  reg [31:0] frequency;

  initial begin
    count   = 0;
    out_clk = 0;
  end

  always @(posedge in_clk) begin
    case (mode)
      0: frequency = 32'd12_500_000;
      1: frequency = 32'd8_333_333;
      2: frequency = 32'd6_250_000;
      3: frequency = 32'd5_000_000;
      default: frequency = 32'd12_500_000;
    endcase
    if (count >= frequency) begin
      count   <= 0;
      out_clk <= ~out_clk;
    end else begin
      count <= count + 1;
    end
  end

endmodule
