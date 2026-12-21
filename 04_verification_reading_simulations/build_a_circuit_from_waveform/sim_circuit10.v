// ============================================================================
// Problem : Sequential circuit 10
// Link    : https://hdlbits.01xz.net/wiki/Sim/circuit10
// ============================================================================

module top_module (
    input  wire clk,
    input  wire a,
    input  wire b,
    output wire q,
    output reg  state
);
    wire a_xor_b;
    wire next_state;
    assign a_xor_b    = a ^ b;
    assign q          = a_xor_b ^ state;
    assign next_state = (a & b) | (a_xor_b & state);
    always @(posedge clk) begin
        state <= next_state;
    end
endmodule