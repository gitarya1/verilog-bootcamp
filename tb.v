`timescale 1ns/1ps
`default_nettype none
module tb;
    reg  [3:0] a, b;
    reg        cin;
    wire [3:0] sum;
    wire       cout;
    reg  [4:0] expected;
    integer i;
    integer errors = 0;

    adder4 dut (.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb);
        for (i = 0; i < 512; i = i + 1) begin
            {cin, a, b} = i;
            #10;
            expected = a + b + cin;
            if ({cout, sum} !== expected) begin
                errors = errors + 1;
                $display("FAIL a=%0d b=%0d cin=%0d -> got %0d, expected %0d",
                         a, b, cin, {cout, sum}, expected);
            end
        end
        if (errors == 0) $display("PASS: all 512 cases");
        else             $display("%0d FAILURES", errors);
        $finish;
    end
endmodule