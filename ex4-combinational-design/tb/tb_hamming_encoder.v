`timescale 1ns/1ps

// Checks src/fourth.v (Hamming(7,4) encoder, standalone top_module) against a reference built from the textbook
// parity equations, for all 16 data values. Code word layout on LED[6:0] = {p1,p2,d1,p4,d2,d3,d4} (position 1 first).
// Run: iverilog -g2012 -o out ../src/fourth.v tb_hamming_encoder.v && vvp out
module tb_hamming_encoder;
  reg  [7:0] Dip;
  wire [9:0] LED;
  wire [3:0] dig;
  wire dp, a, b, c, d, e, f, g;
  integer i, errors = 0;
  reg [3:0] x;
  reg [6:0] expected;

  top_module dut (.Dip(Dip), .Push_button(2'b00), .dig(dig), .LED(LED), .dp(dp),
                  .a(a), .b(b), .c(c), .d(d), .e(e), .f(f), .g(g));

  initial begin
    for (i = 0; i < 16; i = i + 1) begin
      Dip = i; x = i[3:0];   // x[0]=d1 ... x[3]=d4
      #1;
      expected = {x[0]^x[1]^x[3], x[0]^x[2]^x[3], x[0], x[1]^x[2]^x[3], x[1], x[2], x[3]};
      if (LED[6:0] !== expected) begin errors = errors + 1; $display("data %b: got %b want %b", x, LED[6:0], expected); end
    end
    if (errors == 0) $display("PASS hamming encoder"); else $display("FAIL: %0d errors", errors);
    $finish;
  end
endmodule
