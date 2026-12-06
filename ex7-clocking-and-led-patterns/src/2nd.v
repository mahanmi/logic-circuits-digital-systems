module my_module(

    input wire clk,
    output reg [0:0] LED

    );
    
    reg [26:0] count;
    
    initial begin
     LED = 0;
     count = 0;
    end
    
    always @(posedge clk) begin
    
    count <= count + 1;
    
    if(count == 27'd10) begin
    count<=0;
    LED = ~LED;
    end
    
    end
    
endmodule