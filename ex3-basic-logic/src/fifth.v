`timescale 1ns / 1ps

module panj (
    input  wire [3:0] button,
    output wire [4:0] led
);


  reg i0, i1, i2, i3;
  reg b0, b1;

  always @(*) begin
    i0 = !button[0];
    i1 = !button[1];
    i2 = !button[2];
    i3 = !button[3];
    begin
      if (i3) begin
        b0 = 1;
        b1 = 1;
      end else if (i2) begin
        b0 = 1;
        b1 = 0;
      end else if (i1) begin
        b0 = 0;
        b1 = 1;
      end else if (i0) begin
        b0 = 0;
        b1 = 0;
      end else begin
        b0 = 0;
        b1 = 0;
      end
    end
  end

  assign led[0] = b0;
  assign led[1] = b1;

endmodule
