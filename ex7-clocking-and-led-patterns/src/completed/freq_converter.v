`timescale 1ns/1ps

// Added later while preparing this repo (not part of the original coursework); written against the lab manual's module templates.
// Board clock: 50 MHz (PL oscillator, pin U18).
// Manual part 5: out_clk = 4, 6, 8 or 10 Hz for mode 0..3. out_clk toggles every half period,
// i.e. every CLK_HZ / (2 * f) input clocks (rounded to nearest).
// (src/freq_converter.v uses 12.5 M / 8.33 M / 6.25 M / 5 M, which gives 4..10 Hz only for a 100 MHz clock.)
module freq_converter #(
  parameter CLK_HZ = 50_000_000
) (
  input wire in_clk,
  input wire [1:0] mode,
  output reg out_clk
);
  reg [31:0] count = 0;
  initial out_clk = 0;

  wire [31:0] half_period =
      (mode == 2'd0) ? (CLK_HZ + 4)  / 8  :
      (mode == 2'd1) ? (CLK_HZ + 6)  / 12 :
      (mode == 2'd2) ? (CLK_HZ + 8)  / 16 :
                       (CLK_HZ + 10) / 20;

  always @(posedge in_clk) begin
    if (count >= half_period - 1) begin
      count <= 0;
      out_clk <= ~out_clk;
    end else begin
      count <= count + 1;
    end
  end
endmodule
