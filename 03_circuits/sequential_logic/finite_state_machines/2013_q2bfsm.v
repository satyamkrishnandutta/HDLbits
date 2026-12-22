// ============================================================================
// Problem : 2013_q2bfsm
// Link    : https://hdlbits.01xz.net/wiki/Exams/2013_q2bfsm
// ============================================================================

module top_module (
    input clk,
    input resetn,    // active-low synchronous reset
    input x,
    input y,
    output f,
    output g
); 
    parameter [3:0] A=0,B=1,C=2,D=3,E=4,F=5,G=6,H=7,I=8,BW=9;
    reg [3:0] state , next_state;
    
    always @(posedge clk) begin
        if(~resetn) begin
            state<=A;
        end
        else
            state<=next_state;
    end
    
    always @(*) begin
        case(state)
            A : next_state = B;
            B : next_state = BW ;
            BW : next_state = x ? C : BW ;
            C : next_state = x ? C : D ;
            D : next_state = x ? E : BW ;
            E : next_state = y ? F : G ;
            F : next_state = F ;
            G : next_state = y ? H : I ;
            H : next_state = H ;
            I : next_state = I ; 
            default : next_state = A;
        endcase
    end
    
    assign f = (state==B);
    assign g = ((state==E)||(state==F)||(state==G)||(state==H));
endmodule
