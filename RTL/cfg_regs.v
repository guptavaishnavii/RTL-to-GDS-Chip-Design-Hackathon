`timescale 1ns/1ps

module cfg_regs (
    input wire Clock,
    input wire Reset_n,
    input wire cfg_wr,
    input wire [2:0] cfg_wdata,
    output reg [2:0] cfg
);

    always @(posedge Clock or negedge Reset_n)
        if (!Reset_n)
            cfg <= 3'b000;
        else if (cfg_wr)
            cfg <= cfg_wdata;

endmodule