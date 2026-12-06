module top_module (
    input wire [7:0] Dip,
    input wire [1:0] Push_button,
    output wire [3:0] dig,
    output wire [9:0] LED,
    output wire dp,
    output wire a,
    b,
    c,
    d,
    e,
    f,
    g
);

  reg [3:0] Hex;

  assign dig = 4'b0001;

  reg [3:0] product;

  always @(*) begin
    case (Dip[1:0])
      2'b00: begin
        case (Dip[3:2])
          2'b00: product = 4'b0000;
          2'b01: product = 4'b0000;
          2'b10: product = 4'b0000;
          2'b11: product = 4'b0000;
        endcase
      end
      2'b01: begin
        case (Dip[3:2])
          2'b00: product = 4'b0000;
          2'b01: product = 4'b0001;
          2'b10: product = 4'b0010;
          2'b11: product = 4'b0011;
        endcase
      end
      2'b10: begin
        case (Dip[3:2])
          2'b00: product = 4'b0000;
          2'b01: product = 4'b0010;
          2'b10: product = 4'b0100;
          2'b11: product = 4'b0110;
        endcase
      end
      2'b11: begin
        case (Dip[3:2])
          2'b00: product = 4'b0000;
          2'b01: product = 4'b0011;
          2'b10: product = 4'b0110;
          2'b11: product = 4'b1001;
        endcase
      end
    endcase
  end

  always @(*) begin
    Hex = product;

    if (Hex > 15) begin
      Hex = 14;
    end
  end
  Hex_to_7_seg u1 (
      .Hex(Hex),
      .a  (a),
      .b  (b),
      .c  (c),
      .d  (d),
      .e  (e),
      .f  (f),
      .g  (g)
  );



endmodule


module Hex_to_7_seg (
    input wire [3:0] Hex,
    output reg a,
    b,
    c,
    d,
    e,
    f,
    g
);
  always @(Hex) begin
    case (Hex)
      0:  {a, b, c, d, e, f, g} = ~(7'b1111110);
      1:  {a, b, c, d, e, f, g} = ~(7'b0110000);
      2:  {a, b, c, d, e, f, g} = ~(7'b1101101);
      3:  {a, b, c, d, e, f, g} = ~(7'b1111001);
      4:  {a, b, c, d, e, f, g} = ~(7'b0110011);
      5:  {a, b, c, d, e, f, g} = ~(7'b1011011);
      6:  {a, b, c, d, e, f, g} = ~(7'b1011111);
      7:  {a, b, c, d, e, f, g} = ~(7'b1110000);
      8:  {a, b, c, d, e, f, g} = ~(7'b1111111);
      9:  {a, b, c, d, e, f, g} = ~(7'b1111011);
      10: {a, b, c, d, e, f, g} = ~(7'b1110111);  // A
      11: {a, b, c, d, e, f, g} = ~(7'b0011111);  // B
      12: {a, b, c, d, e, f, g} = ~(7'b1001110);  // C
      13: {a, b, c, d, e, f, g} = ~(7'b0111101);  // D
      14: {a, b, c, d, e, f, g} = ~(7'b1001111);  // E
      15: {a, b, c, d, e, f, g} = ~(7'b1000111);  // F
    endcase
  end
endmodule
