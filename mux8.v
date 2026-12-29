`timescale 1ns/1ps
`default_nettype none
module mux8 (
    input  wire [7:0] d,      // 8 data inputs, packed into one bus
    input  wire [2:0] sel,    // which input to pass through
    output reg        y       // 'reg' because it's assigned in an always block
);
    always @(*) begin
        case (sel)
            3'd0: y = d[0];
            3'd1: y = d[1];
            3'd2: y = d[2];
            3'd3: y = d[3];
            3'd4: y = d[4];
            3'd5: y = d[5];
            3'd6: y = d[6];
            3'd7: y = d[7];
            default: y = 1'bx; // unreachable for 0/1 values, but marks bad input
        endcase
    end
endmodule