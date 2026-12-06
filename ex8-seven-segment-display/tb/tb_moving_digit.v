`timescale 1ns/1ps

// Checks src/completed/moving_digit.v: the active digit steps 0001 -> 0010 -> 0100 -> 1000 -> 0001 (and the reverse
// with MOVE_LEFT = 0) and the segments always show the chosen digit.
// Run: iverilog -g2012 -o out ../src/completed/Hex_to_7_seg.v ../src/completed/moving_digit.v tb_moving_digit.v && vvp out
module tb_moving_digit;
  reg clk = 0;
  always #5 clk = ~clk;
  wire [3:0] dig_l, dig_r;
  wire [6:0] seg_l, seg_r, seg_ref;
  wire dp_l, dp_r;
  integer i, errors = 0;
  reg [3:0] exp_l, exp_r;

  moving_digit #(.STEP(4), .MOVE_LEFT(1)) left  (.clk(clk), .dig(dig_l), .a(seg_l[6]), .b(seg_l[5]), .c(seg_l[4]), .d(seg_l[3]), .e(seg_l[2]), .f(seg_l[1]), .g(seg_l[0]), .dp(dp_l));
  moving_digit #(.STEP(4), .MOVE_LEFT(0)) right (.clk(clk), .dig(dig_r), .a(seg_r[6]), .b(seg_r[5]), .c(seg_r[4]), .d(seg_r[3]), .e(seg_r[2]), .f(seg_r[1]), .g(seg_r[0]), .dp(dp_r));
  Hex_to_7_seg ref6 (.Hex(4'd6), .a(seg_ref[6]), .b(seg_ref[5]), .c(seg_ref[4]), .d(seg_ref[3]), .e(seg_ref[2]), .f(seg_ref[1]), .g(seg_ref[0]));

  initial begin
    exp_l = 4'b0001; exp_r = 4'b0001;
    #1;
    for (i = 0; i < 12; i = i + 1) begin
      if (dig_l !== exp_l || dig_r !== exp_r || seg_l !== seg_ref || seg_r !== seg_ref) begin
        errors = errors + 1; $display("step %0d: left %b right %b", i, dig_l, dig_r);
      end
      repeat (4) @(posedge clk); #1;
      exp_l = {exp_l[2:0], exp_l[3]};   // rotate toward dig[3]
      exp_r = {exp_r[0], exp_r[3:1]};   // rotate toward dig[0]
    end
    if (errors == 0) $display("PASS moving digit"); else $display("FAIL: %0d errors", errors);
    $finish;
  end
endmodule
