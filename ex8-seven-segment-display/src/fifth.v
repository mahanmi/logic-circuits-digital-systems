module top_module (
    input wire clk,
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


  reg [26:0] count;
  reg [ 3:0] digit1;
  reg [ 3:0] digit2;
  reg [ 3:0] digit3;
  reg [ 3:0] digit4;
  reg [ 3:0] state;

  always @(posedge clk) begin
    count <= count + 1;
    if (count >= 27'd50_000_000) begin
      count <= 0;
      case (state)
        0: begin
          digit1 <= 4;
          digit2 <= 0;
          digit3 <= 2;
          digit4 <= 1;
          state  <= 1;
        end
        1: begin
          digit1 <= 0;
          digit2 <= 2;
          digit3 <= 1;
          digit4 <= 7;
          state  <= 2;
        end
        2: begin
          digit1 <= 2;
          digit2 <= 1;
          digit3 <= 7;
          digit4 <= 0;
          state  <= 3;
        end
        3: begin
          digit1 <= 1;
          digit2 <= 7;
          digit3 <= 0;
          digit4 <= 5;
          state  <= 4;
        end
        4: begin
          digit1 <= 7;
          digit2 <= 0;
          digit3 <= 5;
          digit4 <= 1;
          state  <= 5;
        end
        5: begin
          digit1 <= 0;
          digit2 <= 5;
          digit3 <= 1;
          digit4 <= 6;
          state  <= 6;
        end
        6: begin
          digit1 <= 5;
          digit2 <= 1;
          digit3 <= 6;
          digit4 <= 4;
          state  <= 7;
        end
        7: begin
          digit1 <= 1;
          digit2 <= 6;
          digit3 <= 4;
          digit4 <= 0;
          state  <= 8;
        end
        8: begin
          digit1 <= 6;
          digit2 <= 4;
          digit3 <= 0;
          digit4 <= 2;
          state  <= 0;
        end
        default: begin
          digit1 <= 14;
          digit2 <= 14;
          digit3 <= 14;
          digit4 <= 14;
          state  <= 0;
        end
      endcase
    end
  end

  Char_raghami u1 (
      .clk   (clk),
      .digit1(digit1),
      .digit2(digit2),
      .digit3(digit3),
      .digit4(digit4),
      .dig   (dig),
      .a     (a),
      .b     (b),
      .c     (c),
      .d     (d),
      .e     (e),
      .f     (f),
      .g     (g)
  );

endmodule

module Char_raghami (
    input wire clk,
    input wire [3:0] digit1,
    input wire [3:0] digit2,
    input wire [3:0] digit3,
    input wire [3:0] digit4,
    output reg [3:0] dig,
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
    count <= count + 1;
    if (count >= 27'd250_000) begin
      count <= 0;
      case (digit)
        0: begin
          output_number <= digit1;
          dig = 4'b0001;
          digit <= 1;
        end
        1: begin
          output_number <= digit2;
          dig = 4'b0010;
          digit <= 2;
        end
        2: begin
          output_number <= digit3;
          dig = 4'b0100;
          digit <= 3;
        end
        3: begin
          output_number <= digit4;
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
