`timescale 1ns / 1ps

module ula #(parameter N=16)(
    input [N-1:0] A, B,
    input [3:0] op,
    output reg [N-1:0] Q
);

wire   [2*N-1:0] s_mul;
assign s_mul = A*B;

always@(*)begin
    case (op)
        4'b0100: Q = A + B;
        4'b0101: Q = A - B;
        4'b011:  Q = s_mul[N-1:0];
        4'b0111: Q = A & B;
        4'b1000: Q = A | B;
        4'b1001: Q = ~A;
        4'b1010: Q = A ^ B;
        default: Q = Q;
    endcase
end

endmodule