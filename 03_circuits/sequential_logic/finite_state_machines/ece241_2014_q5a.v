// ============================================================================
// Problem : ece241_2014_q5a
// Link    : https://hdlbits.01xz.net/wiki/ece241_2014_q5a
// ============================================================================

module top_module (
    input clk,
    input areset,
    input x,
    output z
); 
	parameter A=0 , B=1 , C=2 , D=3;//
    reg [1:0] state , next_state;
    
    always @(posedge clk or posedge areset) begin
        if(areset)
            state<=A;
        else
            state<=next_state;
    end
    
    always @(*) begin
        case(state)
            A : next_state = x ? B : A;
            B : next_state = x ? D : C;
            C : next_state = x ? D : C;
            D : next_state = x ? D : C;
        endcase
    end
    
    always @(*) begin
        case(state)
            A : z=0;
            B : z=1;
            C : z=1;
            D : z=0;
        endcase
    end
endmodule
