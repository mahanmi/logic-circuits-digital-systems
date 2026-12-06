`timescale 1ns/1ps

// Drives src/fsm.v with each of the five 10-bit sequences from the project, once in the order the string is written
// (first character first, which is how the PS code in ../ps sends them) and once in the opposite order, and prints
// the final value of `led`. fsm.v shifts each new bit in at the MSB, so it compares the registered bits with the
// pattern literals in reverse time order: it detects the patterns when they are sent LSB first (checked below:
// LED on for sequences 1-4, off for sequence 5). Sent in the written order the result is only printed.
// Run: iverilog -g2012 -o out ../src/fsm.v tb_fsm.v && vvp out
module tb_fsm;
  reg clk = 0, reset = 1, in_bit = 0;
  wire led, led_debug;
  fsm dut (.clk(clk), .reset(reset), .in_bit(in_bit), .led(led), .led_debug(led_debug));
  always #5 clk = ~clk;

  reg [9:0] seq [0:4];
  integer s, order, errors = 0;

  task send(input [9:0] pattern, input integer msb_first);
    integer j;
    begin
      reset = 1; @(negedge clk); @(negedge clk); reset = 0;
      for (j = 0; j < 10; j = j + 1) begin
        in_bit = msb_first ? pattern[9 - j] : pattern[j];
        @(negedge clk);
      end
      repeat (3) @(negedge clk);
    end
  endtask

  initial begin
    seq[0] = 10'b1010011111; seq[1] = 10'b1110001101; seq[2] = 10'b0100011001;
    seq[3] = 10'b1011001101; seq[4] = 10'b0100001101;
    for (order = 1; order >= 0; order = order - 1) begin
      if (order) $display("-- bits sent in the written order (MSB first)");
      else       $display("-- bits sent in reverse order (LSB first)");
      for (s = 0; s < 5; s = s + 1) begin
        send(seq[s], order);
        $display("sequence %0d (%b): led=%b", s + 1, seq[s], led);
        if (!order && led !== (s < 4)) errors = errors + 1;
      end
    end
    if (errors == 0) $display("PASS fsm (LSB-first order)"); else $display("FAIL fsm: %0d errors", errors);
    $finish;
  end
endmodule
