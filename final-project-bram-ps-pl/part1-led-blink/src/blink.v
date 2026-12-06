`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/06/2025 03:40:12 PM
// Design Name: 
// Module Name: blink
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module blink(
    input clk,
    input bram_led,
    input start,
    output reg led
    );
    
    reg [11:0] counter;
    reg [27:0] counter2;
    
    reg string[0:999];
    reg start_c;
    
    always@(posedge start)begin
    counter=0;
    start_c=1;
    end
    
    always@(posedge clk)begin
    if(start_c)begin
    string[counter]<=bram_led;
    counter<=counter+1;
    if(counter>999)begin
    start_c<=0;
    counter<=0;
    counter2<=0;
    end
    end
    end
    
    always@(posedge clk)begin
    if(counter2>5000000 & !start_c)begin
    counter2<=0;
    counter<=counter+1;
    led<=string[counter];
    end
    end
    
endmodule
