// ============================================================================
// Problem : Sequential circuit 9
// Link    : https://hdlbits.01xz.net/wiki/Sim/circuit9
// ============================================================================

module top_module (
    input clk,
    input a,
    output [3:0] q );
    always @(posedge clk) begin
        if(a==1)begin
            q<=4'b0100;
        end
        else if(q<4'b0110)
            q<=q+4'b0001;
        else
            q<=4'b0000;
    end
endmodule
