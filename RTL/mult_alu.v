`timescale 1ns/1ps

module mult_alu (
    input wire Clock,
    input wire Reset_n,
    input wire [15:0] A, B,
    input wire cfg_wr,
    input wire [2:0] cfg_wdata,
    output reg [31:0] RESULT
);

    reg [15:0] A_reg, B_reg;

    wire [2:0] cfg;
    wire [15:0] alu_result;
    wire signed [31:0] mult_result;

    cfg_regs u_cfg (
        .Clock(Clock),
        .Reset_n(Reset_n),
        .cfg_wr(cfg_wr),
        .cfg_wdata(cfg_wdata),
        .cfg(cfg)
    );

    alu16 u_alu (
        .A(A_reg),
        .B(B_reg),
        .op(cfg[2:1]),
        .Y(alu_result)
    );

    mult16x16 u_mult (
        .A(A_reg),
        .B(B_reg),
        .P(mult_result)
    );

    always @(posedge Clock or negedge Reset_n) begin
        if (!Reset_n) begin
            A_reg <= 0;
            B_reg <= 0;
            RESULT <= 0;
        end
        else begin
            A_reg <= A;
            B_reg <= B;

            if (cfg[0])
                RESULT <= mult_result;
            else
                RESULT <= {{16{alu_result[15]}}, alu_result};
        end
    end

endmodule