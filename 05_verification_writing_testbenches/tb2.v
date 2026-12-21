// ============================================================================
// Problem : Testbench1
// Link    : https://hdlbits.01xz.net/wiki/tb2
// ============================================================================

module top_module();
    reg clk,in;
    reg [2:0]s;
    wire out;
    q7 ins1(.clk(clk),.in(in),.s(s),.out(out));
    initial begin
        clk=1'b0;
        s=2;
        in=0;
        #10 s=6;
        #10 s=2;
        in=1;
        #10 in=0;
        s=7;
        #10 in=1;
        s=0;
        #30 in=0;
    end
    always begin
        #5 clk=~clk;
    end
endmodule

