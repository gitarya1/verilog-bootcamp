`timescale 1ns/1ps
`default_nettype none
module dec3to8 (
    input  wire [2:0] a,      // which output to turn on
    input  wire       en,     // if 0, all outputs are 0
    output reg  [7:0] y
);
    always @(*) begin
        // Step 1: default. Set y to all zeros (this prevents latches)
        y = 8'b0;
        // Step 2: if en is 1, turn on only bit 'a' of y
        if (en)
        y[a] = 1'b1;

    end
endmodule