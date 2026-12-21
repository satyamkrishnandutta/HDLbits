// ============================================================================
// Problem : Testbench2
// Link    : https://hdlbits.01xz.net/wiki/Tb/and
// ============================================================================

module top_module();
    reg out;
    reg [1:0] in;
    andgate ins1(.in(in),.out(out));
    initial begin
        in=2'b00;
        #10 in=2'b01;
        #10 in=2'b10;
        #10 in=2'b11;
    end
endmodule
