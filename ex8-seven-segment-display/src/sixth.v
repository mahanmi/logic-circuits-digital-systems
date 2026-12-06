module top_module (
    input wire clk,
    input wire [7:0] Dip,
    input wire [1:0] Push_button,
    output wire [3:0] dig,
    output wire [9:0] LED,
    output reg dp,
    output wire a,
    b,
    c,
    d,
    e,
    f,
    g
);


  reg [26:0] count;
  reg [3:0] digit1;
  reg [3:0] digit2;
  reg [3:0] digit3;
  reg [3:0] digit4;
  wire [3:0] digit1R;
  wire [3:0] digit2R;
  wire [3:0] digit3R;
  wire [3:0] digit4R;
  reg [3:0] state;
  reg click;
  reg down;
  reg button_controller;
  reg pause;

  wire ten_hz_clk;

  Clocking_wizard u2 (
      .clk       (clk),
      .ten_hz_clk(ten_hz_clk)
  );

  always @(posedge ten_hz_clk) begin
    if (Push_button[0]) begin
      digit1 = digit1R;
      digit2 = digit2R;
      digit3 = digit3R;
      digit4 = digit4R;
      pause  = 0;
    end else if (button_controller) begin
      if (Push_button[1]) begin
        pause = ~pause;
        if (click) begin
          down = ~down;
          
        end else begin
          click = ~click;
        end
        button_controller = 0;
      end
    end else if (~Push_button[1]) begin
      button_controller = 1;
    end
    if (!pause) begin
      if (down) begin
        if (state == 0) begin
          if (digit1 == 0) begin
            digit1 = 9;
            if (digit2 == 0) begin
              digit2 = 9;
              if (digit3 == 0) begin
                digit3 = 9;
                if (digit4 == 0) begin
                  digit4 = 9;
                end else begin
                  digit4 = digit4 - 1;
                end
              end else begin
                digit3 = digit3 - 1;
              end
            end else begin
              digit2 = digit2 - 1;
            end
          end else begin
            digit1 = digit1 - 1;
          end
        end
        state = state + 1;
        if (state == 10) begin
          state = 0;
        end
      end else begin
        if (digit1 == 9) begin
          digit1 <= 0;
          dp <= ~dp;
          if (digit2 == 9) begin
            digit2 <= 0;
            if (digit3 == 9) begin
              digit3 <= 0;
              if (digit4 == 9) begin
                digit4 <= 0;
              end else begin
                digit4 <= digit4 + 1;
              end
            end else begin
              digit3 <= digit3 + 1;
            end
          end else begin
            digit2 <= digit2 + 1;
          end
        end else if (digit1 < 9) begin
          digit1 <= digit1 + 1;
        end else begin
          digit1 <= 0;
        end
      end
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

  eight_bit_to_decimal u3 (
      .in    (Dip[7:0]),
      .digit1(digit1R),
      .digit2(digit2R),
      .digit3(digit3R),
      .digit4(digit4R)
  );

endmodule

module Clocking_wizard (
    input  wire clk,
    output reg  ten_hz_clk
);

  reg [26:0] count;

  always @(posedge clk) begin
    count <= count + 1;
    if (count >= 27'd2_500_000) begin
      count <= 0;
      ten_hz_clk <= ~ten_hz_clk;
    end
  end

endmodule

module eight_bit_to_decimal (
    input  wire [7:0] in,
    output reg  [3:0] digit1,
    output reg  [3:0] digit2,
    output reg  [3:0] digit3,
    output reg  [3:0] digit4
);

  always @(in) begin
    digit1 = in % 10;
    digit2 = (in / 10) % 10;
    digit3 = (in / 100) % 10;
    digit4 = (in / 1000);
  end

endmodule

module Char_raghami (
    input wire clk,
    input wire [3:0] digit4,
    input wire [3:0] digit3,
    input wire [3:0] digit2,
    input wire [3:0] digit1,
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
