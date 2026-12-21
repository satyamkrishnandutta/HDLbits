// ============================================================================
// Problem : ece241_2013_q4
// Link    : https://hdlbits.01xz.net/wiki/ece241_2013_q4
// ============================================================================

module top_module (
    input clk,
    input reset,
    input [3:1] s,
    output fr3,
    output fr2,
    output fr1,
    output dfr
); 
    //A=3'b111,B=3'b011,C=3'001,D=3'b000;
    parameter A=0,B=1,C=2,D=3;
    reg [1:0] present_state,next_state;
    
    always@(posedge clk)begin
        if(reset)begin
            present_state<=D;
            dfr<=1;
        end
        else begin
            present_state<=next_state;
            if (next_state < present_state)
                dfr <= 1'b0;
            else if (next_state > present_state)
                dfr <= 1'b1;
        end
    end
    
    always @(*)begin
        case(present_state)
            A :next_state = (s==3'b111) ? A : B; 
            B : begin
                if(s==3'b011)
                    next_state=B;
                else if(s==3'b001)
                    next_state=C;
                else
                    next_state=A;
            end
            C :begin
                if(s==3'b001)
                    next_state=C;
                else if(s==3'b000)
                    next_state=D;
                else
                    next_state=B;
            end
                D :next_state = (s==3'b000) ? D : C;
            default : next_state = D;
        endcase
    end
    
    always @(*)begin
        case (present_state)
            D: {fr1, fr2, fr3} = 3'b111;
            C: {fr1, fr2, fr3} = 3'b110;
            B: {fr1, fr2, fr3} = 3'b100;
            A: {fr1, fr2, fr3} = 3'b000;
            default: {fr1, fr2, fr3} = 3'b111;
        endcase
    end
	
endmodule
