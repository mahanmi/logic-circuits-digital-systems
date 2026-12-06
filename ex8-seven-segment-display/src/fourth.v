module top_module (
    input wire clk,
    input wire [7:0] Dip,
    input wire [1:0] Push_button,
    output reg [3:0] dig,
    output reg [9:0] LED,
    output wire dp,
    output wire a,
    b,
    c,
    d,
    e,
    f,
    g
);

  reg [26:0] count;
  reg [ 3:0] digit;
  reg [ 3:0] output_number;

  always @(posedge clk) begin

    count  <= count + 1;
    LED[0] <= ~LED[0];

    if (count >= 27'd50_000_000) begin
      count <= 0;
      case (digit)
        0: begin
          output_number <= 4;
          dig = 4'b0001;
          digit <= 1;
        end
        1: begin
          output_number <= 4;
          dig = 4'b0010;
          digit <= 2;
        end
        2: begin
          output_number <= 4;
          dig = 4'b0100;
          digit <= 3;
        end
        3: begin
          output_number <= 4;
          dig = 4'b1000;
          digit <= 0;
        end
        default: begin
          output_number <= 14;
          dig = 4'b1111;
          digit <= 0;
        end
      endcase
    end

  end

  Hex_to_7_seg u1 (
      .Hex(output_number),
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
      11: {a, b, c, d, e, f, g} = ~(7'b0011111);  // b
      12: {a, b, c, d, e, f, g} = ~(7'b1001110);  // C
      13: {a, b, c, d, e, f, g} = ~(7'b0111101);  // d
      14: {a, b, c, d, e, f, g} = ~(7'b1001111);  // E
      15: {a, b, c, d, e, f, g} = ~(7'b1000111);  // F
    endcase
  end
endmodule
