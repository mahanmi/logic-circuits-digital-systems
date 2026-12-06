`timescale 1ns/1ps

// Added later while preparing this repo (not part of the original coursework); follows the module structure described
// in the lab manual's 7-segment experiment, part "timer": clocking_wizard (10 Hz clock) + chained counter modules.
// Board clock: 50 MHz. Display layout, right to left: tenths of a second (0-9), seconds (0-9), tens of seconds (0-5),
// minutes (0-9). Assumptions (the original files use the same ones): dig[0] selects the rightmost digit, dig is active-high,
// segments are active-low.
// Needs Hex_to_7_seg.v from this folder.

// 50 MHz -> 10 Hz: toggle every 2,500,000 clocks
module clocking_wizard #(
  parameter HALF_PERIOD = 2_500_000
) (
  input wire clk,
  output reg ten_hz_clk
);
  reg [31:0] count = 0;
  initial ten_hz_clk = 0;
  always @(posedge clk) begin
    if (count == HALF_PERIOD - 1) begin
      count <= 0;
      ten_hz_clk <= ~ten_hz_clk;
    end else begin
      count <= count + 1;
    end
  end
endmodule

// counts 0..N while enable is high; done is high when the output equals N and enable is high
module counter #(
  parameter N = 9
) (
  input wire clk,
  input wire enable,
  output reg [3:0] out,
  output wire done
);
  initial out = 0;
  assign done = enable && (out == N);
  always @(posedge clk) begin
    if (enable) out <= (out == N) ? 4'd0 : out + 4'd1;
  end
endmodule

// shows four hex digits by switching the active digit every SLOT clocks (2 ms at 50 MHz with SLOT = 100,000)
module seg_mux #(
  parameter SLOT = 100_000
) (
  input wire clk,
  input wire [3:0] d0, d1, d2, d3,
  output reg [3:0] dig,
  output wire a, b, c, d, e, f, g
);
  reg [31:0] count = 0;
  reg [1:0] sel = 0;
  reg [3:0] value;

  always @(posedge clk) begin
    if (count == SLOT - 1) begin
      count <= 0;
      sel <= sel + 1;
    end else begin
      count <= count + 1;
    end
  end

  always @(*) begin
    case (sel)
      2'd0: begin dig = 4'b0001; value = d0; end
      2'd1: begin dig = 4'b0010; value = d1; end
      2'd2: begin dig = 4'b0100; value = d2; end
      default: begin dig = 4'b1000; value = d3; end
    endcase
  end

  Hex_to_7_seg decoder (.Hex(value), .a(a), .b(b), .c(c), .d(d), .e(e), .f(f), .g(g));
endmodule

module timer_top #(
  parameter HALF_PERIOD = 2_500_000,
  parameter SLOT = 100_000
) (
  input wire clk,
  output wire [3:0] dig,
  output wire a, b, c, d, e, f, g,
  output wire dp
);
  wire ten_hz_clk;
  wire [3:0] tenths, secs, sec_tens, mins;
  wire done_tenths, done_secs, done_sec_tens, done_mins;

  clocking_wizard #(.HALF_PERIOD(HALF_PERIOD)) wizard (.clk(clk), .ten_hz_clk(ten_hz_clk));

  counter #(.N(9)) c_tenths   (.clk(ten_hz_clk), .enable(1'b1),          .out(tenths),   .done(done_tenths));
  counter #(.N(9)) c_secs     (.clk(ten_hz_clk), .enable(done_tenths),   .out(secs),     .done(done_secs));
  counter #(.N(5)) c_sec_tens (.clk(ten_hz_clk), .enable(done_secs),     .out(sec_tens), .done(done_sec_tens));
  counter #(.N(9)) c_mins     (.clk(ten_hz_clk), .enable(done_sec_tens), .out(mins),     .done(done_mins));

  seg_mux #(.SLOT(SLOT)) display (.clk(clk), .d0(tenths), .d1(secs), .d2(sec_tens), .d3(mins),
                                  .dig(dig), .a(a), .b(b), .c(c), .d(d), .e(e), .f(f), .g(g));
  assign dp = 1'b1;   // decimal point off (active-low)
endmodule
