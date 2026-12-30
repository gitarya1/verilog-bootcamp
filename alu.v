`timescale 1ns/1ps
`default_nettype none
module alu (
    input  wire [31:0] a, b,
    input  wire [3:0]  op,
    output reg  [31:0] y,
    output wire        zero
);
    `include "alu_ops.vh"

    wire [4:0] shamt = b[4:0];     // shift amount: bottom 5 bits only

    always @(*) begin
        y = 32'd0;                 // default: no latch possible
        case (op)
            ALU_ADD:  y = a + b;
            ALU_SUB:  y = a - b;
            ALU_AND:  y = a & b;
            ALU_OR:   y = a | b;
            ALU_XOR:  y = a ^ b;
            ALU_SLT:  y = {31'd0, $signed(a) < $signed(b)};  // signed compare
            ALU_SLTU: y = {31'd0, a < b};                    // unsigned compare
            ALU_SLL:  y = a << shamt;
            ALU_SRL:  y = a >> shamt;
            ALU_SRA:  y = $signed(a) >>> shamt;   // <-- BUG HUNT #3: this was wrong on purpose
            default:  y = 32'd0;
        endcase
    end

    assign zero = (y == 32'd0);
endmodule