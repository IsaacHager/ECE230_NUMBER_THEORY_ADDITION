module onehot(
    input w,
    input clk,
    input reset,
    output z,
    output [4:0] states
);
    wire Bnext, Cnext, Dnext, Enext;
    wire Astate, Bstate, Cstate, Dstate, Estate;

    dff Adff(
        .Default(1'b1),
        .D(1'b0),
        .clk(clk),
        .reset(reset),
        .Q(Astate)
    );

    dff Bdff(
        .Default(1'b0),
        .D(Bnext),
        .clk(clk),
        .reset(reset),
        .Q(Bstate)
    );

    dff Cdff(
        .Default(1'b0),
        .D(Cnext),
        .clk(clk),
        .reset(reset),
        .Q(Cstate)
    );
    
    dff Ddff(
        .Default(1'b0),
        .D(Dnext),
        .clk(clk),
        .reset(reset),
        .Q(Dstate)
    );
    
    dff Edff(
        .Default(1'b0),
        .D(Enext),
        .clk(clk),
        .reset(reset),
        .Q(Estate)
    );

    assign z = Cstate | Estate;

    assign Bnext = (Astate | Dstate | Estate) & ~w;
    assign Cnext = (Cstate | Bstate) & ~w;
    assign Dnext = (Astate | Bstate | Cstate) & w;
    assign Enext = (Dstate | Estate) & w;
    
    assign states[0] = Astate;
    assign states[1] = Bstate;
    assign states[2] = Cstate;
    assign states[3] = Dstate;
    assign states[4] = Estate;
endmodule