`timescale 1ns/1ps

// Exhaustive self-checking test for first.v (aval) and the files in src/completed.
// Run: iverilog -g2012 -o /tmp/tb_ex3 ../src/first.v ../src/completed/*.v tb_ex3.v && vvp /tmp/tb_ex3
module tb_ex3;
  reg [3:0] button;
  wire [4:0] l_first, l_sop, l_mux, l_prio;
  integer i, errors = 0;
  reg exp_f, exp_m;
  reg [2:0] exp_p;

  aval              u1 (.button(button), .led(l_first));
  sop_function      u2 (.button(button), .LED(l_sop));
  mux_function      u3 (.button(button), .LED(l_mux));
  priority_encoder  u4 (.button(button), .LED(l_prio));

  initial begin
    for (i = 0; i < 16; i = i + 1) begin
      button = i;
      #1;
      if (l_first !== {3'b000, (button[0] | button[1]) ^ (button[2] & button[3]), button[2] & button[3]}) begin
        errors = errors + 1; $display("aval mismatch at %b", button);
      end
      exp_f = (i==0||i==2||i==4||i==5||i==8||i==10||i==12||i==13);
      if (l_sop !== {4'b0, exp_f}) begin errors = errors + 1; $display("sop mismatch at %0d", i); end
      exp_m = (button[2] & button[0] & button[1]) | (button[2] & (button[0] | button[1]));   // F = CAB + C(A+B)
      if (l_mux !== {4'b0, exp_m}) begin errors = errors + 1; $display("mux mismatch at %b", button); end
      exp_p = (~button[3]) ? 3'd4 : (~button[2]) ? 3'd3 : (~button[1]) ? 3'd2 : (~button[0]) ? 3'd1 : 3'd0;
      if (l_prio !== {2'b0, exp_p}) begin errors = errors + 1; $display("prio mismatch at %b", button); end
    end
    if (errors == 0) $display("PASS ex3"); else $display("FAIL ex3: %0d errors", errors);
    $finish;
  end
endmodule
