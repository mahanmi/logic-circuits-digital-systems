`timescale 1ns/1ps

// Self-checking test for src/completed/timer.v with a fast 10 Hz clock (HALF_PERIOD = 5) and fast multiplexing.
// Checks the four counters against the elapsed tick count (through the 9:59.9 -> 0:00.0 wrap) and that each
// multiplexed digit shows the right value.
// Run: iverilog -g2012 -o out ../src/completed/*.v tb_timer.v && vvp out
module tb_timer;
  reg clk = 0;
  always #5 clk = ~clk;

  wire [3:0] dig;
  wire a, b, c, d, e, f, g, dp;
  timer_top #(.HALF_PERIOD(5), .SLOT(4)) dut (.clk(clk), .dig(dig), .a(a), .b(b), .c(c), .d(d), .e(e), .f(f), .g(g), .dp(dp));

  integer ticks = 0, errors = 0;
  reg [3:0] shown;
  wire [6:0] ref_seg;
  Hex_to_7_seg ref_dec (.Hex(shown), .a(ref_seg[6]), .b(ref_seg[5]), .c(ref_seg[4]), .d(ref_seg[3]),
                        .e(ref_seg[2]), .f(ref_seg[1]), .g(ref_seg[0]));

  always @(*) begin
    case (dig)
      4'b0001: shown = dut.tenths;
      4'b0010: shown = dut.secs;
      4'b0100: shown = dut.sec_tens;
      4'b1000: shown = dut.mins;
      default: shown = 4'hx;
    endcase
  end

  // every 10 Hz tick: counters must equal the digits of the elapsed time
  always @(posedge dut.ten_hz_clk) begin
    ticks = ticks + 1;
    #1;
    if (dut.tenths   !== (ticks % 10) || dut.secs !== ((ticks / 10) % 10) ||
        dut.sec_tens !== ((ticks / 100) % 6) || dut.mins !== ((ticks / 600) % 10)) begin
      errors = errors + 1;
      $display("tick %0d: got %0d:%0d%0d.%0d", ticks, dut.mins, dut.sec_tens, dut.secs, dut.tenths);
    end
  end

  // multiplexer: segments must match the selected digit, exactly one digit active
  always @(negedge clk) begin
    if (!(dig == 4'b0001 || dig == 4'b0010 || dig == 4'b0100 || dig == 4'b1000) ||
        {a, b, c, d, e, f, g} !== ref_seg) begin
      errors = errors + 1;
      $display("mux error at %0t: dig=%b seg=%b", $time, dig, {a, b, c, d, e, f, g});
    end
  end

  initial begin
    #(10 * 10 * 6500);   // 6500 ticks of 10 clocks each: past one full 10-minute wrap
    if (ticks < 6400) begin errors = errors + 1; $display("too few ticks: %0d", ticks); end
    if (errors == 0) $display("PASS timer"); else $display("FAIL timer: %0d errors", errors);
    $finish;
  end
endmodule
