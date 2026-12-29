`timescale 1ns/1ps
`default_nettype none
module prienc8 (
    input  wire [7:0] req,    // request lines; bit 7 has the highest priority
    output reg  [2:0] idx,    // number of the highest active request
    output reg        valid   // 1 if any request is active
);
    always @(*) begin
        // Step 1: defaults. idx = 0, valid = 0
        idx = 3'd0;
        valid = 1'b0;
        // Step 2: if/else-if chain, checking req[7] first, then req[6] ... down to req[0].
            
            if (req[7]) begin
                idx   = 3'd7;
                valid = 1'b1;
            end
            else if (req[6]) begin
                idx   = 3'd6;
                valid = 1'b1;
            end
            else if (req[5]) begin
                idx = 3'd5;
                valid = 1'b1;
            end
            else if (req[4]) begin
                idx= 3'd4;
                valid = 1'b1;
            end
            else if (req[3]) begin 
                idx = 3'd3;
                valid = 1'b1;
            end
            else if (req[2]) begin 
                idx = 3'd2;
                valid = 1'b1;
            end
            else if (req[1]) begin 
                idx = 3'd1;
                valid = 1'b1;
            end 
            else if (req[0]) begin
                idx = 3'd0;
                valid = 1'b1;
            end
               // ... you continue: req[5], req[4], ... down to req[0]
    end
    endmodule