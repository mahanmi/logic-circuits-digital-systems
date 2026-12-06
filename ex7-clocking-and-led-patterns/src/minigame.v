module miniGame (
    input wire clk,
    input wire gameReset,
    input wire button,
    output reg [4:0] LED,
    output reg [1:0] mode  // Level number
);

  initial begin
    mode = 2'b00;
    LED  = 5'b00001;
  end

  reg [3:0] state;
  reg button_controller;
  wire rsButton = ~gameReset;
  wire gameButton = ~button;

  always @(posedge clk) begin
    if (gameReset) begin
      mode <= 2'b00;
      LED  <= 5'b00001;
    end else begin
      case (state)
        0: begin
          LED   <= 5'b00001;
          state <= 1;
        end
        1: begin
          LED   <= 5'b00010;
          state <= 2;
        end
        2: begin
          LED   <= 5'b00100;
          state <= 3;
        end
        3: begin
          LED   <= 5'b01000;
          state <= 4;
        end
        4: begin
          LED   <= 5'b10000;
          state <= 0;
        end
        5: begin
          LED <= 5'b11111;
        end
        default: begin
          LED   <= 5'b00001;
          state <= 0;
        end
      endcase
    end
  end

  always @(gameButton) begin
    if (gameButton & button_controller) begin
      button_controller = 0;
      if (LED == 5'b00100) begin
        if (mode == 3) begin
          state = 5;
        end else begin
          mode  = mode + 1;
          state = 0;
        end
      end else begin
        mode  = 0;
        state = 0;
      end
    end else begin
      button_controller = ~gameButton;
    end

  end


endmodule
