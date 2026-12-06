module top_module (
    input wire clk,
    input wire [3:0] button,
    output reg [4:0] LED,
    output reg led_t
);

  reg [31:0] count;
  reg [15:0] speed;
  reg [3:0] state;
  reg button_controller;
  reg frequency;
  reg start;

  initial begin
    count = 0;
    LED   = 0;
  end

  always @(posedge clk) begin
    if (~button[0]) begin
      count = 9;
      speed = 128;
    end

    case (speed)
      0: speed = 1;
      1: frequency = 256000000 / 64;
      2: frequency = 256000000 / 32;
      4: frequency = 256000000 / 16;
      8: frequency = 256000000 / 8;
      16: frequency = 256000000 / 4;
      32: frequency = 256000000 / 2;
      64: frequency = 256000000;
      128: frequency = 256000000 * 2;
      256: frequency = 256000000 * 4;
      512: frequency = 256000000 * 8;
      1028: frequency = 256000000 * 16;
      2048: frequency = 256000000 * 32;
      4096: frequency = 256000000 * 64;
      default: frequency = 25600000;
    endcase

    if (count >= frequency) begin
      count <= 0;
      led_t <= ~led_t;
      if (state == 9) begin
        state = 0;
      end else begin
        state = state + 1;
      end
    end else begin
      count <= count + 1;
    end

    case (state)
      4'd0: LED <= 5'b00001;
      4'd1: LED <= 5'b00011;
      4'd2: LED <= 5'b00111;
      4'd3: LED <= 5'b01111;
      4'd4: LED <= 5'b11111;
      4'd5: LED <= 5'b11110;
      4'd6: LED <= 5'b11100;
      4'd7: LED <= 5'b11000;
      4'd8: LED <= 5'b10000;
      4'd9: LED <= 5'b00000;
      default: LED <= 5'b00001;
    endcase

    if (button_controller) begin

      if (~button[1] & button[2]) begin
        button_controller = 0;
        if (speed != 4096) begin
          speed <= speed * 2;
        end else begin
          speed <= speed;
        end
      end else if (button[1] & ~button[2]) begin
        button_controller = 0;
        speed = speed / 2;
      end

    end else if (button[1] & button[2]) begin
      button_controller = 1;
    end
  end

  always @(negedge button[0], negedge button[1]) begin
    if (~button[0] & button[1]) begin
      speed = speed / 2;
    end else if (button[0] & ~button[1]) begin
      speed = speed * 2;
    end
  end

endmodule
