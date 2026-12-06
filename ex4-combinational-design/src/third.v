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

  wire [3:0] A = Dip[3:0];
  wire [3:0] B = Dip[7:4];
  wire op = Push_button[1];
  wire overflow;
  assign LED[0] = overflow;

  wire [3:0] B_op = (op) ? ~B + 1 : B;

  wire [3:0] SUM;
  wire cout;
  wire [3:0] Hex;

  full_adder_4bit u1 (
      .A(A),
      .B(B_op),
      .cin(1'b0),
      .S(SUM),
      .cout(cout),
      .overflow(overflow)
  );

  two_comp_to_magnitude u2 (
      .S (SUM),
      .M (Hex),
      .dp(dp)
  );

  Hex_to_7_seg u3 (
      .Hex(Hex),
      .a  (a),
      .b  (b),
      .c  (c),
      .d  (d),
      .e  (e),
      .f  (f),
      .g  (g)
  );

  assign dig = 4'b0001;

endmodule

module two_comp_to_magnitude (
    input wire [3:0] S,
    output wire [3:0] M,
    output wire dp
);

  assign dp = (S[3]) ? 1'b1 : 1'b0;
  assign M  = (dp) ? ~S + 1 : S;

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

module full_adder_4bit (
    input wire [3:0] A,
    input wire [3:0] B,
    input wire cin,
    output wire [3:0] S,
    output wire cout,
    output wire overflow
);

  wire [3:0] c;

  full_adder fa1 (
      A[0],
      B[0],
      cin,
      S[0],
      c[0]
  );

  full_adder fa2 (
      A[1],
      B[1],
      c[0],
      S[1],
      c[1]
  );

  full_adder fa3 (
      A[2],
      B[2],
      c[1],
      S[2],
      c[2]
  );

  full_adder fa4 (
      A[3],
      B[3],
      c[2],
      S[3],
      c[3]
  );

  assign cout = c[3];

  assign overflow = c[3] ^ c[2];

endmodule

module full_adder (
    input  wire A,
    input  wire B,
    input  wire cin,
    output wire S,
    output wire cout
);

  wire [1:0] c;

  wire so;

  half_adder ha1 (
      A,
      B,
      so,
      c[0]
  );

  half_adder ha2 (
      so,
      cin,
      S,
      c[1]
  );

  assign cout = c[1] | c[0];

endmodule

module half_adder (
    input  a,
    b,
    output s,
    c
);

  assign s = a ^ b;
  assign c = a & b;

endmodule
