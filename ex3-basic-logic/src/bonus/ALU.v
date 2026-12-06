module alu (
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


  always @(Dip) begin
    case (Dip[3:0])
      0: Hex = Dip[7:6] + Dip[5:4];
      1: Hex = Dip[7:6] + Dip[5:4];
      2: Hex = Dip[7:6] | Dip[5:4];
      3: Hex = Dip[7:6] & Dip[5:4];
      default: Hex = 14;
    endcase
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

