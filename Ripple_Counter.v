`timescale 1ns / 1ps

module Ripple_Counter(
    input clk,
    input reset,
    output [2:0] Q,
    output notQ
    );
    
    T_Flipflop tff1 (
        .T(1'b1),
        .clk(clk),
        .reset(reset),
        .Q(Q[0]),
        .notQ()
    );
    
    T_Flipflop tff2 (
        .T(1'b1),
        .clk(Q[0]),
        .reset(reset),
        .Q(Q[1]),
        .notQ()
    );
    
    T_Flipflop tff3 (
        .T(1'b1),
        .clk(Q[1]),
        .reset(reset),
        .Q(Q[2]),
        .notQ(notQ)
    );
    
endmodule








