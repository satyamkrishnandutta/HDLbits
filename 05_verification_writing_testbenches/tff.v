// ============================================================================
// Problem : AND gate
// Link    : https://hdlbits.01xz.net/wiki/Tb/tff
// ============================================================================

module top_module ();
	reg clk,reset,t;
    wire q;
    tff ins1(.clk(clk),.reset(reset),.t(t),.q(q));
    initial begin
        clk=1'b0;
        reset=1'b1;
        t=1'b0;
        #10 reset=1'b0;
        t=1'b1;
    end
    
    always begin
        #5 clk=~clk;
    end
endmodule
