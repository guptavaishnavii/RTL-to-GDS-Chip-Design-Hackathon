`timescale 1ns/1ps

module alu16 (
    input wire [15:0] A, B,
    input wire [1:0] op,
    output reg [15:0] Y
);

    always @(*) begin
        case (op)
            2'b00: Y = A + B;
            2'b01: Y = A - B;
            2'b10: Y = A & B;
            2'b11: Y = A ^ B;
            default: Y = 16'b0;
        endcase
    end

endmodule