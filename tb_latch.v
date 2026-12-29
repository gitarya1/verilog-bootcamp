`timescale 1ns/1ps
`default_nettype none
module tb_latch;
    reg a, b, sel;
    wire y;
    mux2_latch dut (.a(a), .b(b), .sel(sel), .y(y));

    initial begin
        $dumpfile("latch.vcd");
        $dumpvars(0, tb_latch);
        a = 1; b = 0; sel = 0; #10;
        $display("sel=0 a=1 b=0 -> y=%b (expect 1)", y);
        sel = 1;               #10;
        $display("sel=1 a=1 b=0 -> y=%b (expect 0)", y);
        a = 0;                 #10;
        $display("sel=1 a=0 b=0 -> y=%b (expect 0)", y);
        $finish;
    end
endmodule