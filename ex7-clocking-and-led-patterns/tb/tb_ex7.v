`timescale 1ns/1ps

// Self-checking tests for src/completed (LEDBlinkPL, freq_converter, LED_flow, miniGame) with shortened parameters.
// Run: iverilog -g2012 -o out ../src/completed/*.v tb_ex7.v && vvp out
module tb_ex7;
  reg clk = 0;
  always #5 clk = ~clk;
  integer errors = 0;

  // ---- LEDBlinkPL: toggles every 10 clocks
  wire [0:0] blink;
  LEDBlinkPL #(.TOGGLE_CYCLES(10)) u_blink (.clk(clk), .LED(blink));

  // ---- freq_converter: half periods in clocks, small CLK_HZ so the test is short
  reg [1:0] mode_fc = 0;
  wire out_fc;
  freq_converter #(.CLK_HZ(10000)) u_fc (.in_clk(clk), .mode(mode_fc), .out_clk(out_fc));
  // default instance (50 MHz) only used to read the half period
  reg [1:0] mode_50 = 0;
  wire out_50;
  freq_converter u_fc50 (.in_clk(clk), .mode(mode_50), .out_clk(out_50));

  // ---- LED_flow with STEP = 64 clocks
  reg b1 = 1, b2 = 1;
  wire [4:0] flow;
  LED_flow #(.STEP(64)) u_flow (.clk(clk), .button1(b1), .button2(b2), .LED(flow));

  // ---- miniGame driven directly (one clock = one game tick)
  reg g_reset = 0, g_btn = 1;
  wire [4:0] g_led;
  wire [1:0] g_mode;
  miniGame u_game (.clk(clk), .gameReset(g_reset), .button(g_btn), .LED(g_led), .mode(g_mode));

  integer i, t0, t1, n, toggles;
  reg last;

  task check(input cond, input [255:0] msg);
    if (!cond) begin errors = errors + 1; $display("FAIL: %0s", msg); end
  endtask

  // press once while the LED pattern `want` is lit, one tick wide
  task press_when(input [4:0] want);
    begin
      while (g_led !== want) @(negedge clk);
      g_btn = 0; @(negedge clk); g_btn = 1; @(negedge clk);
    end
  endtask

  initial begin
    // LEDBlinkPL
    toggles = 0; last = blink;
    repeat (100) begin @(posedge clk); #1; if (blink !== last) begin toggles = toggles + 1; last = blink; end end
    check(toggles == 10, "LEDBlinkPL toggles 10 times in 100 clocks");

    // freq_converter: measure the time between two successive edges of out_fc (= half period) for each mode
    for (i = 0; i < 4; i = i + 1) begin
      mode_fc = i;
      repeat (3000) @(posedge clk);          // let the divider settle after the mode change
      @(out_fc); t0 = $time; @(out_fc); t1 = $time;
      n = (t1 - t0) / 10;
      case (i)
        0: check(n == (10000 + 4) / 8,   "freq_converter mode 0 half period");
        1: check(n == (10000 + 6) / 12,  "freq_converter mode 1 half period");
        2: check(n == (10000 + 8) / 16,  "freq_converter mode 2 half period");
        3: check(n == (10000 + 10) / 20, "freq_converter mode 3 half period");
      endcase
    end
    // 50 MHz defaults: 4/6/8/10 Hz
    mode_50 = 0; #1; check(u_fc50.half_period == 6250000, "50 MHz mode 0 = 4 Hz");
    mode_50 = 1; #1; check(u_fc50.half_period == 4166667, "50 MHz mode 1 = 6 Hz");
    mode_50 = 2; #1; check(u_fc50.half_period == 3125000, "50 MHz mode 2 = 8 Hz");
    mode_50 = 3; #1; check(u_fc50.half_period == 2500000, "50 MHz mode 3 = 10 Hz");

    // LED_flow: pattern order and the speed buttons
    begin : flow_test
      reg [4:0] expected [0:9];
      integer k, step_t0, step_t1;
      expected[0]=5'b10000; expected[1]=5'b11000; expected[2]=5'b11100; expected[3]=5'b11110; expected[4]=5'b11111;
      expected[5]=5'b01111; expected[6]=5'b00111; expected[7]=5'b00011; expected[8]=5'b00001; expected[9]=5'b00000;
      // find the start of the cycle
      while (flow !== 5'b10000) @(negedge clk);
      for (k = 0; k < 10; k = k + 1) begin
        check(flow === expected[k], "LED_flow pattern step");
        @(flow); step_t0 = $time;
      end
      // measure the step time, press button2 (double speed), measure again
      @(flow); step_t0 = $time; @(flow); step_t1 = $time;
      check((step_t1 - step_t0) / 10 == 64, "LED_flow initial step = STEP clocks");
      b2 = 0; repeat (5) @(negedge clk); b2 = 1; repeat (5) @(negedge clk);
      @(flow); step_t0 = $time; @(flow); step_t1 = $time;
      check((step_t1 - step_t0) / 10 == 32, "LED_flow button2 halves the step time");
      b1 = 0; repeat (5) @(negedge clk); b1 = 1; repeat (5) @(negedge clk);
      @(flow); step_t0 = $time; @(flow); step_t1 = $time;
      check((step_t1 - step_t0) / 10 == 64, "LED_flow button1 doubles the step time again");
    end

    // miniGame
    g_reset = 0; repeat (3) @(negedge clk); g_reset = 1;
    check(g_mode == 0 && g_led == 5'b00001, "game starts at level 0");
    press_when(5'b00100); check(g_mode == 1, "hit at middle LED -> level 1");
    press_when(5'b00001); check(g_mode == 0, "miss -> back to level 0");
    press_when(5'b00100); press_when(5'b00100);
    check(g_mode == 2, "two hits -> level 2");
    press_when(5'b00100);
    repeat (10) @(negedge clk);
    check(g_led == 5'b11111 && g_mode == 2, "three hits -> all LEDs stay on");
    g_reset = 0; repeat (2) @(negedge clk);
    check(g_led == 5'b00001 && g_mode == 0, "gameReset restarts");
    g_reset = 1;

    if (errors == 0) $display("PASS ex7"); else $display("FAIL ex7: %0d errors", errors);
    $finish;
  end

  initial begin #50_000_000; $display("TIMEOUT"); $finish; end
endmodule
