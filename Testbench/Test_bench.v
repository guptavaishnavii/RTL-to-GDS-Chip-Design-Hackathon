`timescale 1ns/1ps

module Test_bench;

    reg Clock = 0, Reset_n = 0, cfg_wr = 0;
    reg [2:0] cfg_wdata = 0;
    reg [15:0] A0, B0, A1, B1, y0, y1;
    reg signed [32:0] e;
    wire [32:0] SUM;

    integer i, errors = 0;

    y3_dual dut (
        Clock, Reset_n,
        A0, B0, A1, B1,
        cfg_wr, cfg_wdata, SUM
    );

    always #5 Clock = ~Clock;

    function [15:0] alu(
        input [15:0] a, b,
        input [1:0] op
    );
        case(op)
            0: alu = a + b;
            1: alu = a - b;
            2: alu = a & b;
            3: alu = a ^ b;
        endcase
    endfunction

    initial begin

        repeat (3) @(negedge Clock);
        Reset_n = 1;
        cfg_wr = 1;

        for (i = 0; i < 1000; i = i + 1) begin

            A0 = $random;
            B0 = $random;
            A1 = $random;
            B1 = $random;
            cfg_wdata = i;

            y0 = alu(A0, B0, cfg_wdata[2:1]);
            y1 = alu(A1, B1, cfg_wdata[2:1]);

            if (cfg_wdata[0])
                e = $signed(A0) * $signed(B0)
                  + $signed(A1) * $signed(B1);
            else
                e = $signed(y0) + $signed(y1);

            repeat (3) @(negedge Clock);

            if (SUM !== e)
                errors = errors + 1;

        end

        if (errors == 0)
            $display("TEST PASSED");
        else
            $display("TEST FAILED: %0d errors", errors);

        $finish;
    end

endmodule