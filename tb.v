`timescale 1ns/1ps
`default_nettype none
module tb;
    // mux8 signals
    reg  [7:0] d;
    reg  [2:0] sel;
    wire       y_mux;
    // dec3to8 signals
    reg  [2:0] a;
    reg        en;
    wire [7:0] y_dec;
    // prienc8 signals
    reg  [7:0] req;
    wire [2:0] idx;
    wire       valid;

    mux8    u_mux (.d(d), .sel(sel), .y(y_mux));
    dec3to8 u_dec (.a(a), .en(en), .y(y_dec));
    prienc8 u_pe  (.req(req), .idx(idx), .valid(valid));

    integer i, k;
    integer errors = 0;
    reg [2:0] exp_idx;
    reg       exp_valid;

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb);

        // ---- mux8: every select x every data pattern = 2048 cases
        for (i = 0; i < 2048; i = i + 1) begin
            {sel, d} = i;
            #1;
            if (y_mux !== d[sel]) begin
                errors = errors + 1;
                $display("MUX FAIL  sel=%0d d=%b -> y=%b", sel, d, y_mux);
            end
        end

        // ---- dec3to8: every address x enable = 16 cases
        for (i = 0; i < 16; i = i + 1) begin
            {en, a} = i;
            #1;
            if (y_dec !== (en ? (8'b1 << a) : 8'b0)) begin
                errors = errors + 1;
                $display("DEC FAIL  en=%b a=%0d -> y=%b", en, a, y_dec);
            end
        end

        // ---- prienc8: every request pattern = 256 cases
        for (i = 0; i < 256; i = i + 1) begin
            req = i;
            #1;
            exp_valid = (req != 0);
            exp_idx   = 0;
            for (k = 0; k < 8; k = k + 1)
                if (req[k]) exp_idx = k;    // last set bit found = highest
            if (valid !== exp_valid || (exp_valid && idx !== exp_idx)) begin
                errors = errors + 1;
                $display("PE FAIL   req=%b -> idx=%0d valid=%b (expected %0d, %b)",
                         req, idx, valid, exp_idx, exp_valid);
            end
        end

        if (errors == 0) $display("PASS: all 2320 cases");
        else             $display("%0d FAILURES", errors);
        $finish;
    end
endmodule