`timescale 1ns / 1ps
/*
*trabalha-se com três pois posso usar três registradores 
*ao mesmo tempo: dois para ler e outro para escrever
*Note que é somente um para escrita, pois somente na linha em
*registers[Rd_sel] <= Rd; tem escrita.
*/

module register_file #(parameter N=16)(
    input clk, rst, Rd_wr,
    input [2:0] Rd_sel, Rm_sel, Rn_sel,
    input [N-1:0] Rd,
    output [N-1:0] Rm, Rn 
);

    reg [N-1:0] registers [0:7];
    integer i;
    
    always @(posedge clk) begin
        if(rst)begin
            for(i = 0; i < 8; i = i + 1)begin
                registers[i] <= {N{1'b0}}; // registers[i] <= 0;
            end
        end else if(Rd_wr) begin
            registers[Rd_sel] <= Rd;
        end
    end
 //leitura   
    assign Rm = registers[Rm_sel];
    assign Rn = registers[Rn_sel];
endmodule




















