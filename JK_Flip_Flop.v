`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/07/2025 09:28:08 AM
// Design Name: 
// Module Name: JK_Flip_Flop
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


module JK_Flip_Flop(
    input J, K,
    input clk,
    output Q,
    output notQ
    );
    
    assign D = (Q & ~K) | (notQ & J);
        
    D_Flip_Flop dff(
        .D(D),
        .clk(clk),
        .Q(Q),
        .notQ(notQ)
    );        
    
endmodule
