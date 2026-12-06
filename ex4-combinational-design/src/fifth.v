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

  reg c0, c1, c2;

  reg [3:0] ei;

  reg [3:0] x;

  always @(Dip) begin

    x  = {Dip[6], Dip[5], Dip[4], Dip[2]};

    c0 = Dip[0] ^ Dip[2] ^ Dip[4] ^ Dip[6];
    c1 = Dip[1] ^ Dip[2] ^ Dip[5] ^ Dip[6];
    c2 = Dip[3] ^ Dip[4] ^ Dip[5] ^ Dip[6];

    ei = {1'b0, c2, c1, c0};

    if (ei == 4'b0011) begin
      x[0] = ~x[0];
    end else if (ei == 4'b0101) begin
      x[1] = ~x[1];
    end else if (ei == 4'b0110) begin
      x[2] = ~x[2];
    end else if (ei == 4'b0111) begin
      x[3] = ~x[3];
    end else begin
      x = x;
    end
  end

  assign LED[3:0] = x;

  Hex_to_7_seg u1 (
      .Hex(ei),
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
