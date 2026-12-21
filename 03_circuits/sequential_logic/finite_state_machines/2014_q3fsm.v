// ============================================================================
// Problem : 2014_q3fsm
// Link    : https://hdlbits.01xz.net/wiki/Exams/2014_q3fsm
// ============================================================================

module top_module (
    input clk,
    input reset,   // Synchronous reset
    input s,
    input w,
    output z
);
	parameter A=0,B=1;
    reg [1:0] count;
    reg [1:0] tick;
    reg state,next_state;
    reg z_reg;
    
    always @(posedge clk)begin
        if(reset) begin
            state<=A;
            tick<=0;
            count<=0;
            z_reg<=0;
        end
        else begin
            state<=next_state;
            
            if((state==B) && (tick < 2)) begin
            	tick<=tick+1;
                z_reg<=0;
                if(w==1)
                	count<=count+1;
            end
        	else begin
            	tick<=0;
            	count<=0;
                
                if(tick==2) begin
                    z_reg<=((count+w)==2);
                end
        	end
            
        end
        
        
    end
    
    always @(*) begin
        case (state)
            A : next_state = s ? B : A;
            B : next_state = B;
        endcase
    end
    
    assign z=z_reg;
endmodule
