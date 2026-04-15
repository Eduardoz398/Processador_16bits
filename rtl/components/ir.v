
module ir #(parameter N=16) (
    input [N-1:0] D,
    output reg [N-1:0] Q,
    input ld,
    input clk, rst
);

always @(posedge clk) begin
    if (rst)
        Q <= 0;
    else if (ld)
        Q <= D;
end








endmodule