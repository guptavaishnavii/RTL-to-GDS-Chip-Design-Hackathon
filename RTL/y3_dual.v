`timescale 1ns/1ps

module y3_dual (
    input wire Clock, Reset_n,
    input wire [15:0] A0, B0, A1, B1,
    input wire cfg_wr,
    input wire [2:0] cfg_wdata,
    output reg [32:0] SUM
);

    wire [31:0] r0, r1;

    mult_alu u_m0 (
        .Clock(Clock),
        .Reset_n(Reset_n),
        .A(A0),
        .B(B0),
        .cfg_wr(cfg_wr),
        .cfg_wdata(cfg_wdata),
        .RESULT(r0)
    );

    mult_alu u_m1 (
        .Clock(Clock),
        .Reset_n(Reset_n),
        .A(A1),
        .B(B1),
        .cfg_wr(cfg_wr),
        .cfg_wdata(cfg_wdata),
        .RESULT(r1)
    );

    always @(posedge Clock or negedge Reset_n)
        if (!Reset_n)
            SUM <= 0;
        else
            SUM <= {r0[31], r0} + {r1[31], r1};

endmodule