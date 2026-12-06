`timescale 1ns/1ps

// Checks src/fifth.v (Hamming(7,4) decoder, standalone top_module): for every data value and every single-bit error
// (plus "no error") the corrected data must appear on LED[3:0]. Also checks the displayed error position:
// the syndrome shown on the 7-segment display must equal the 1-based position of the flipped bit (0 = none).
// Run: iverilog -g2012 -o out ../src/fifth.v tb_hamming_decoder.v && vvp out
module tb_hamming_decoder;
  reg  [7:0] Dip;
  wire [9:0] LED;
  wire [3:0] dig;
  wire dp, a, b, c, d, e, f, g;
  integer i, p, errors = 0;
  reg [3:0] x;
  reg [6:0] word;
  reg [6:0] seg_expected;

  top_module dut (.Dip(Dip), .Push_button(2'b00), .dig(dig), .LED(LED), .dp(dp),
                  .a(a), .b(b), .c(c), .d(d), .e(e), .f(f), .g(g));

  // 7-segment pattern (active-low, {a..g}) for hex digits 0..7, copied from the lab-provided decoder
  function [6:0] seg(input [3:0] n);
    case (n)
      0: seg = ~7'b1111110; 1: seg = ~7'b0110000; 2: seg = ~7'b1101101; 3: seg = ~7'b1111001;
      4: seg = ~7'b0110011; 5: seg = ~7'b1011011; 6: seg = ~7'b1011111; default: seg = ~7'b1110000;
    endcase
  endfunction

  initial begin
    for (i = 0; i < 16; i = i + 1) begin
      x = i[3:0];
      // Dip[0] = position 1 ... Dip[6] = position 7; data bits at positions 3,5,6,7
      word = 7'b0;
      word[0] = x[0]^x[1]^x[3];
      word[1] = x[0]^x[2]^x[3];
      word[2] = x[0];
      word[3] = x[1]^x[2]^x[3];
      word[4] = x[1];
      word[5] = x[2];
      word[6] = x[3];
      for (p = 0; p <= 7; p = p + 1) begin   // p = 0: no error, p = 1..7: flip position p
        Dip = {1'b0, word};
        if (p != 0) Dip[p-1] = ~Dip[p-1];
        #1;
        seg_expected = seg(p[3:0]);
        if (LED[3:0] !== x) begin errors = errors + 1; $display("data %b err@%0d: LED %b", x, p, LED[3:0]); end
        if ({a,b,c,d,e,f,g} !== seg_expected) begin errors = errors + 1; $display("data %b err@%0d: display %b", x, p, {a,b,c,d,e,f,g}); end
      end
    end
    if (errors == 0) $display("PASS hamming decoder"); else $display("FAIL: %0d errors", errors);
    $finish;
  end
endmodule
