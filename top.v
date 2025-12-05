`timescale 1ns / 1ps

module top(
    input btnU, 
    input btnC, 
    output [6:0] led
    );
    
    Ripple_Counter ripCo(
        .clk(btnC),
        .reset(btnU),
        .Q(led[2:0]),
        .notQ()
    );
    
    Modulo_Divider modDi(
        .clk(btnC),
        .reset(btnU),
        .Q(led[5:3]),
        .out(led[6])
    );
endmodule








