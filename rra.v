module RoundRobin(input clk,
                    input rst,
                    input [3:0]req,
                    output reg [3:0]grant);
    // state encoding 
    parameter s0=2'b00, s1=2'b01, s2=2'b10, s3=2'b11;
    reg [1:0]current_state, next_state;


    always @(posedge clk)begin
        if(rst)begin
            grant = 4'b0000;
            current_state<=s0;
        end
        else begin
            current_state<=next_state;
        end
    end
    
    always @(posedge clk)begin
        case(current_state)
            s0:begin
                if(req[0])begin
                    grant <= 4'b0001;
                    next_state <= s1;
                end
                else if(req[1])begin
                    grant <= 4'b0010;
                    next_state <= s2;
                end
                else if(req[2])begin
                    grant <= 4'b0100;
                    next_state <= s3;
                end
                else if(req[3])begin
                    grant <= 4'b1000;
                    next_state <= s0;
                end
                else begin
                    grant<=4'b0000;
                    next_state<=s0;
                end
            end

            s1:begin
                if(req[1])begin
                    grant<=4'b0010;
                    next_state <= s2;
                end
                else if(req[2])begin
                    grant<=4'b0100;
                    next_state <= s3;
                end
                else if(req[3])begin
                    grant<=4'b1000;
                    next_state <= s0;
                end
                else if(req[0])begin
                    grant<=4'b0001;
                    next_state <= s1;
                end
                else begin
                    grant<=4'b0000;
                    next_state<=s1;
                end
            end

            s2:begin
                if(req[2])begin
                    grant<=4'b0100;
                    next_state<=s3;
                end
                else if(req[3])begin
                    grant<=4'b1000;
                    next_state<=s0;
                end
                else if(req[0])begin
                    grant<=4'b0001;
                    next_state<=s1;
                end
                else if(req[1])begin
                    grant<=4'b0010;
                    next_state<=s2;
                end
                else begin
                    grant<=4'b0000;
                    next_state<=s2;
                end
            end

            s3:begin
                if(req[3])begin
                    grant<=4'b1000;
                    next_state<=s0;
                end
                else if(req[0])begin
                    grant<=4'b0001;
                    next_state<=s1;
                end
                else if(req[1])begin
                    grant<=4'b0010;
                    next_state<=s2;
                end
                else if(req[2])begin
                    grant<=4'b0100;
                    next_state <= s3;
                end
                else begin
                    grant<=4'b0000;
                    next_state<=s3;
                end
            end
        endcase
    end
endmodule