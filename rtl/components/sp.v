
`timescale 1ns / 1ps

module sp #(parameter N=16) (
    input clk, rst,
    input [N-1:0] D,
    output reg [N-1:0] Q,
    input ld 
);

always @(posedge clk) begin
    if (rst)
        Q <= 0;
    else
        Q <= ld ? Q+2 : Q;  //se sp_inc = 1, sp+=2. Do contrario, sp =sp
end

endmodule