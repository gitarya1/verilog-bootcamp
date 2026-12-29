`timescale 1ns/1ps
`default_nettype none
module mux2_bh (
    input  wire a, b, sel,
    output reg  y
);
    always @(*) begin
        if (sel) y = b;
        else     y = a;
    end
endmodule