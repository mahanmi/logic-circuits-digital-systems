module top_module (
    input wire clk,
    input wire [7:0] Dip,
    input wire [1:0] Push_button,
    output wire [3:0] dig,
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

  assign dig = 4'b1111;


  always @(posedge clk) begin

    count <= count + 1;

    if (count >= 27'd25_000_000) begin
      LED[0] <= ~LED[0];
      count  <= 0;
      case (digit)
        0: output_number <= 4;
        1: output_number <= 0;
        2: output_number <= 2;
        3: output_number <= 1;
        4: output_number <= 7;
        5: output_number <= 0;
        6: output_number <= 5;
        7: output_number <= 1;
        8: output_number <= 6;
        default: begin
          output_number <= 14;
          digit <= 0;
        end
      endcase
      digit <= digit + 1;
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
      11: {a, b, c, d, e, f, g} = ~(7'b0011111);  // B
      12: {a, b, c, d, e, f, g} = ~(7'b1001110);  // C
      13: {a, b, c, d, e, f, g} = ~(7'b0111101);  // D
      14: {a, b, c, d, e, f, g} = ~(7'b1001111);  // E
      15: {a, b, c, d, e, f, g} = ~(7'b1000111);  // F
    endcase
  end
endmodule
