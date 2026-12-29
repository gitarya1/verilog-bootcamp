`timescale 1ns/1ps
`default_nettype none
module tb_bh;
    reg a, b, sel;
    wire y;
    integer errors = 0;

    mux2_bh dut (.a(a), .b(b), .sel(sel), .y(y));

    // A task is a reusable chunk of testbench code, like a function you call
    task check(input expected);
        begin
            #1;   // give the design a moment to respond
            if (y !== expected) begin
                errors = errors + 1;
                $display("a=%b b=%b sel=%b -> y=%b, expected %b   <-- WRONG", a, b, sel, y, expected);
            end
            else
                $display("a=%b b=%b sel=%b -> y=%b   ok", a, b, sel, y);
            #9;
        end
    endtask

    initial begin
        $dumpfile("bh.vcd");
        $dumpvars(0, tb_bh);

        a = 0; b = 1; sel = 0;  check(0);   // Step 1
        sel = 1;                check(1);   // Step 2
        a = 1;                  check(1);   // Step 3
        b = 0;                  check(0);   // Step 4
        sel = 0;                check(1);   // Step 5

        if (errors == 0) $display("PASS");
        else             $display("%0d FAILURES", errors);
        $finish;
    end
endmodule