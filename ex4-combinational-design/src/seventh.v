module top_module (
    input wire [7:0] Dip,
    input wire [1:0] Push_button,
    input wire [3:0] button,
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

  wire [7:0] noise = {
    Dip[4], Dip[5], Dip[6], Dip[7], ~button[0], ~button[1], ~button[2], ~button[3]
  };

  wire [7:0] encoder_output;

  encoder encoder_inst (
      .Dip(Dip),
      .out(encoder_output)
  );

  reg [7:0] transmited_data;

  always @(noise) begin
    transmited_data = noise ^ encoder_output;
  end

  decoder decoder_inst (
      .Dip(transmited_data),
      .dig(dig),
      .LED(LED),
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


module encoder (
    input  wire [7:0] Dip,
    output wire [7:0] out
);

  wire [3:0] x = Dip[3:0];

  wire [3:0] parry;

  assign parry[0] = x[0] ^ x[1] ^ x[2] ^ x[3] ^ parry[1] ^ parry[2] ^ parry[3];
  assign parry[1] = x[0] ^ x[1] ^ x[3];
  assign parry[2] = x[0] ^ x[2] ^ x[3];
  assign parry[3] = x[1] ^ x[2] ^ x[3];

  assign out[7:0] = {parry[0], parry[1], parry[2], x[0], parry[3], x[1], x[2], x[3]};

endmodule

module decoder (
    input wire [0:7] Dip,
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

  reg c0, c1, c2, c3;

  reg [3:0] ei;

  reg [3:0] x;

  reg double_error;

  assign dig = 4'b0001;

  always @(Dip) begin

    x  = {Dip[7], Dip[6], Dip[5], Dip[3]};

    c0 = Dip[0] ^ Dip[1] ^ Dip[2] ^ Dip[3] ^ Dip[4] ^ Dip[5] ^ Dip[6] ^ Dip[7];
    c1 = Dip[1] ^ Dip[3] ^ Dip[5] ^ Dip[7];
    c2 = Dip[2] ^ Dip[3] ^ Dip[6] ^ Dip[7];
    c3 = Dip[4] ^ Dip[5] ^ Dip[6] ^ Dip[7];


    ei = {1'b0, c3, c2, c1};

    if (ei == 4'b0011) begin
      x[0] = ~x[0];
    end else if (ei == 4'b0101) begin
      x[1] = ~x[1];
    end else if (ei == 4'b0110) begin
      x[2] = ~x[2];
    end else if (ei == 4'b0111) begin
      x[3] = ~x[3];
    end else begin
      ei = ei;
    end

    if ((c1 | c2 | c3) & !c0) begin
      ei = 14;
      x  = 4'b1111;
    end else begin
      ei = ei;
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

