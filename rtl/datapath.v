`timescale 1ns / 1ps

module datapath #(parameter N=16)(
    input clk, rst,
    input [3:0] ula_op,
    input [2:0] Rd_sel, Rm_sel, Rn_sel,
    input [N-1:0] dout,
    input [N-1:0] immed,
    input Rd_wr,          // 1 bit: habilita escrita no register file
    input [1:0] RF_sel    // 2 bits: seleciona entre 4 entradas do mux
);

    wire [N-1:0] Rm, Rn;        // saídas do register file
    wire [N-1:0] ula_result;    // saída da ULA
    wire [N-1:0] D_BUS;         // saída do mux → entrada Rd do register file

    mux_4x1 #(.N(N)) mux_Rm (
        .I0(Rm),
        .I1(dout),
        .I2(immed),
        .I3(ula_result),
        .sel(RF_sel),
        .Q(D_BUS)
    );

    register_file #(.N(N)) reg_file (
        .clk(clk),
        .rst(rst),
        .Rd_wr(Rd_wr),
        .Rd_sel(Rd_sel),
        .Rm_sel(Rm_sel),
        .Rn_sel(Rn_sel),
        .Rd(D_BUS),
        .Rm(Rm),
        .Rn(Rn)
    );

    ula #(.N(N)) inst_ula (
        .A(Rm),
        .B(Rn),
        .op(ula_op),
        .Q(ula_result)
    );

endmodule