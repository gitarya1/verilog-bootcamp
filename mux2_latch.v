`timescale 1ns/1ps
`default_nettype none
module mux2_latch (
    input  wire a, b, sel,
    output reg  y
);
    always @(*) begin
        y = b;
        if (sel == 1'b0)
            y = a;
        // forgot the 'else y = b;' and there's no default at the top
    end
endmodule