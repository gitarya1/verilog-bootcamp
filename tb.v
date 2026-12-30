`timescale 1ns/1ps
`default_nettype none
module tb;
    `include "alu_ops.vh"

    reg  [31:0] a, b;
    reg  [3:0]  op;
    wire [31:0] y;
    wire        zero;

    integer i, j, k;
    integer errors = 0;
    integer tests  = 0;
    reg [31:0] edge_vals [0:5];

    alu dut (.a(a), .b(b), .op(op), .y(y), .zero(zero));

    // Reference model: same answers, computed a different way
    function [31:0] ref_alu(input [31:0] p, input [31:0] q, input [3:0] o);
        reg [63:0] ext;
        begin
            case (o)
                ALU_ADD:  ref_alu = p + q;
                ALU_SUB:  ref_alu = p + ~q + 32'd1;                 // two's complement subtraction
                ALU_AND:  ref_alu = p & q;
                ALU_OR:   ref_alu = p | q;
                ALU_XOR:  ref_alu = p ^ q;
                ALU_SLT:  ref_alu = (p[31] != q[31]) ? {31'd0, p[31]}  // signs differ: the negative one is smaller
                                                     : {31'd0, p < q}; // same sign: plain compare works
                ALU_SLTU: ref_alu = {31'd0, p < q};
                ALU_SLL:  ref_alu = p << q[4:0];
                ALU_SRL:  ref_alu = p >> q[4:0];
                ALU_SRA:  begin
                              ext     = {{32{p[31]}}, p};             // 64 bits: 32 copies of the sign bit, then p
                              ext     = ext >> q[4:0];
                              ref_alu = ext[31:0];
                          end
                default:  ref_alu = 32'd0;
            endcase
        end
    endfunction

    task check;
        reg [31:0] exp;
        begin
            #1;
            exp   = ref_alu(a, b, op);
            tests = tests + 1;
            if (y !== exp || zero !== (exp == 32'd0)) begin
                errors = errors + 1;
                if (errors <= 20)   // don't flood the screen
                    $display("FAIL op=%0d a=%h b=%h -> y=%h zero=%b, expected y=%h",
                             op, a, b, y, zero, exp);
            end
        end
    endtask

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb);

        edge_vals[0] = 32'h00000000;   // 0
        edge_vals[1] = 32'h00000001;   // 1
        edge_vals[2] = 32'hFFFFFFFF;   // -1
        edge_vals[3] = 32'h7FFFFFFF;   // largest positive
        edge_vals[4] = 32'h80000000;   // most negative
        edge_vals[5] = 32'h0000001F;   // 31: the biggest shift

        for (k = 0; k <= 9; k = k + 1) begin
            op = k;
            for (i = 0; i < 6; i = i + 1)              // every pair of edge values
                for (j = 0; j < 6; j = j + 1) begin
                    a = edge_vals[i];
                    b = edge_vals[j];
                    check;
                end
            for (i = 0; i < 1000; i = i + 1) begin     // 1000 random pairs
                a = $random;
                b = $random;
                check;
            end
        end

        if (errors == 0) $display("PASS: all %0d tests", tests);
        else             $display("%0d FAILURES out of %0d tests", errors, tests);
        $finish;
    end
endmodule