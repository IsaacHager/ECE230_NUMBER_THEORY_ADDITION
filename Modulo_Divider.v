`timescale 1ns / 1ps

module Modulo_Divider(
    input clk, 
    input reset,
    output [2:0] Q,
    output out
    );
    
    wire w0, w1;
    wire [2:0] counter;
    wire [2:0] states;
    
    Full_Adder fa1(
        .A(Q[0]),
        .B(1'b1),
        .Cin(1'b0),
        .Cout(w0),
        .Y(counter[0])
    );
    
    D_Flipflop dff1(
        .D(states[0]),
        .clk(clk),
        .reset(reset),
        .Q(Q[0]),
        .notQ()
    );
    
    Full_Adder fa2(
        .A(Q[1]),
        .B(1'b0),
        .Cin(w0),
        .Cout(w1),
        .Y(counter[1])
    );
    
    D_Flipflop dff2(
        .D(states[1]),
        .clk(clk),
        .reset(reset),
        .Q(Q[1]),
        .notQ()
    );
   
    Full_Adder fa3(
        .A(Q[2]),
        .B(1'b0),
        .Cin(w1),
        .Cout(),
        .Y(counter[2])
    );
    
    D_Flipflop dff3(
        .D(states[2]),
        .clk(clk),
        .reset(reset),
        .Q(Q[2]),
        .notQ()
    );
    
    assign modulo = Q == 3'b101;
    assign states = (modulo) ? 3'b000 : counter;
    
    assign flip = modulo ^ out;
    
    D_Flipflop dffOut(
        .D(flip),
        .clk(clk),
        .reset(reset),
        .Q(out),
        .notQ()
   );
    
endmodule









