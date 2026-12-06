module fsm (
    input  wire clk,
    input  wire reset,
    input  wire in_bit,
    output reg  led,
    output reg  led_debug
);

  reg [9:0] shift_reg;

  always @(posedge clk or posedge reset) begin
    if (reset) begin
      shift_reg <= 10'b0;
      led <= 0;
    end else begin
      shift_reg <= {in_bit, shift_reg[9:1]};

      case (shift_reg)
        10'b1010011111, 10'b1110001101, 10'b0100011001, 10'b1011001101: led <= 1;
        10'b0100001101: led <= 0;
        default: led_debug <= 1;
      endcase
    end
  end

endmodule
