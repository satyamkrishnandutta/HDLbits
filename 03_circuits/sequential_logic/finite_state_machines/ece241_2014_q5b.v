// ============================================================================
// Problem : ece241_2014_q5b
// Link    : https://hdlbits.01xz.net/wiki/ece241_2014_q5b
// ============================================================================


module top_module (
    input clk,
    input areset,
    input x,
    output z
); 
	parameter A=0 , B=1;//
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
            B : next_state = B;
        endcase
    end
    
    always @(*) begin
        if(state==A)
            z=x;
        else
            z=~x;
    end
endmodule
