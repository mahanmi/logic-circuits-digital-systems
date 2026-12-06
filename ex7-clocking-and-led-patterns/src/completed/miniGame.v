`timescale 1ns/1ps

// Added later while preparing this repo (not part of the original coursework); written against the lab manual's module templates.
// Board clock: 50 MHz (PL oscillator, pin U18).
// Manual part 2.3 / pre-lab Q6: mini game as an FSM. One LED sweeps across the 5 LEDs; the player presses the button
// while the middle LED (state 2) is lit. Success -> next level (faster clock via mode); miss -> back to level 1.
// Three levels (mode 0, 1, 2 = slow, medium, fast); clearing the last one lights all LEDs until gameReset.
// Buttons are active-low. clk is the slow game clock (out_clk of freq_converter).
// State 0..4 = LED position, 5 = won. mode 3 of freq_converter (10 Hz) is not used by this game.
module miniGame #(
  parameter LAST_LEVEL = 2
) (
  input wire clk,
  input wire gameReset,
  input wire button,
  output reg [4:0] LED,
  output reg [1:0] mode  // Level number
);
  localparam WIN = 3'd5;

  reg [2:0] state = 0;
  reg prev = 1'b1;
  initial mode = 0;

  always @(posedge clk) begin
    prev <= button;
    if (!gameReset) begin
      state <= 0;
      mode  <= 0;
    end else if (state != WIN) begin
      if (prev & ~button) begin           // button pressed since the last tick
        if (state == 3'd2) begin
          if (mode == LAST_LEVEL) begin
            state <= WIN;
          end else begin
            mode  <= mode + 1;
            state <= 0;
          end
        end else begin
          mode  <= 0;
          state <= 0;
        end
      end else begin
        state <= (state == 3'd4) ? 3'd0 : state + 1;
      end
    end
  end

  always @(*) begin
    case (state)
      0: LED = 5'b00001;
      1: LED = 5'b00010;
      2: LED = 5'b00100;
      3: LED = 5'b01000;
      4: LED = 5'b10000;
      default: LED = 5'b11111;
    endcase
  end
endmodule

// Block-design equivalent from the manual: mode -> freq_converter -> game clock.
module mini_game_top (
  input wire clk,
  input wire gameReset,
  input wire button,
  output wire [4:0] LED,
  output wire [1:0] mode
);
  wire game_clk;
  freq_converter fc (.in_clk(clk), .mode(mode), .out_clk(game_clk));
  miniGame game (.clk(game_clk), .gameReset(gameReset), .button(button), .LED(LED), .mode(mode));
endmodule
