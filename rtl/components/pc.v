
`timescale 1ns / 1ps

module pc #(parameter N=16) (
    input clk, rst,
    input [N-1:0] D,
    output reg [N-1:0] Q,
    input ld // recebe de pc inc sempre no fetch
);

always @(posedge clk) begin
    if (rst)
        Q <= 0;
    else
        Q <= ld ? (Q + 2) : (Q + D);
end

endmodule