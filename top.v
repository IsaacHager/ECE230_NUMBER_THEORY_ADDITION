`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/07/2025 09:05:29 AM
// Design Name: 
// Module Name: top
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


module top(
    input [3:0] sw,
    input btnC,
    output [5:0] led
    );
    
    D_Flip_Flop dff(
        .D(sw[0]),
        .clk(btnC),
        .Q(led[0]),
        .notQ(led[1])
    );
    
    JK_Flip_Flop jkff(
        .J(sw[1]),
        .K(sw[2]),
        .clk(btnC),
        .Q(led[2]),
        .notQ(led[3])
    );
    
    JK_Flip_Flop tff(
        .J(sw[3]),
        .K(sw[3]),
        .clk(btnC),
        .Q(led[4]),
        .notQ(led[5])
    );
    
endmodule
