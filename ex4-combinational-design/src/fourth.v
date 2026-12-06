module top_module (
    input wire [7:0] Dip,
    input wire [1:0] Push_button,
    output wire [3:0] dig,
    output wire [9:0] LED,
    output wire dp,
    output wire a,
    b,
    c,
    d,
    e,
    f,
    g
);  //103 rahimi

  wire [3:0] x = Dip[3:0];

  wire [2:0] parry;

  assign parry[0] = x[0] ^ x[1] ^ x[3];
  assign parry[1] = x[0] ^ x[2] ^ x[3];
  assign parry[2] = x[1] ^ x[2] ^ x[3];

  assign LED[6:0] = {parry[0], parry[1], x[0], parry[2], x[1], x[2], x[3]};

endmodule
