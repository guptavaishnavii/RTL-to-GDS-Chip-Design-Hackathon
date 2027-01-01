`timescale 1ns/1ps

module mult16x16 (
    input wire signed [15:0] A, B,
    output wire signed [31:0] P
);

    assign P = A * B;

endmodule