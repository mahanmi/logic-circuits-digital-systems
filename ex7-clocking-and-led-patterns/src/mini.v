module frequency_converter (
    input in_clk,
    input [1:0] mode,
    output reg out_clk
);
  reg [31:0] clk_divisor;
  reg [31:0] clk_counter;

  initial begin
    clk_divisor = 26'd12500000;
    clk_counter = 0;
    out_clk = 0;
  end


  parameter DIV_6HZ = 26'd8333333;
  parameter DIV_4HZ = 26'd12500000;
  parameter DIV_8HZ = 26'd6250000;
  parameter DIV_10HZ = 26'd5000000;

  always @(posedge in_clk) begin
    case (mode)
      2'b00:   clk_divisor <= DIV_4HZ;
      2'b01:   clk_divisor <= DIV_6HZ;
      2'b10:   clk_divisor <= DIV_8HZ;
      2'b11:   clk_divisor <= DIV_10HZ;
      default: clk_divisor <= DIV_4HZ;
    endcase
  end

  always @(posedge in_clk) begin
    if (clk_counter >= clk_divisor - 1) begin
      clk_counter <= 0;
      out_clk <= ~out_clk;
    end else begin
      clk_counter <= clk_counter + 1;
    end
  end
endmodule

module minigame (
    input wire clk,
    input wire gameReset,
    input wire button,
    output reg [4:0] LED,
    output reg [1:0] mode
);

  reg [2:0] game_state;
  reg button_controller;
  initial begin
    game_state = 0;
    mode = 0;
    LED = 5'b00001;
  end

  always @(posedge clk) begin
    if (gameReset == 0) begin
      game_state <= 0;
      mode <= 0;
      LED <= 5'b00001;
    end else begin
      case (game_state)
        3'd0: LED <= 5'b00001;
        3'd1: LED <= 5'b00010;
        3'd2: LED <= 5'b00100;
        3'd3: LED <= 5'b01000;
        3'd4: LED <= 5'b10000;
        3'd5: LED <= 5'b11111;
        default: LED <= 5'b00001;
      endcase

      if (game_state == 3'd4) begin
        game_state <= 3'd0;
      end else begin
        game_state <= game_state + 1;
      end

      if (~button & button_controller) begin
        button_controller = 0;
        if (game_state == 2) begin
          if (mode == 3) begin
            game_state <= 5;
          end else begin
            mode <= mode + 1;
          end
        end else begin
          mode <= 0;
          game_state <= 0;
        end
      end else begin
        button_controller = button;
      end
    end
  end
endmodule
