`timescale 1ns / 1ps

// Objetivo: carregar R3=12, R4=3, depois somar R3+R4 e salvar em R5

module datapath_tb;

    parameter N = 16;

    reg clk, rst;
    reg [3:0] ula_op;       
    reg [2:0] Rd_sel, Rm_sel, Rn_sel;
    reg [N-1:0] dout;
    reg [N-1:0] immed;
    reg Rd_wr;      
    reg [1:0] RF_sel;       

    datapath #(.N(N)) dut (
        .clk    (clk),
        .rst    (rst),
        .RF_sel (RF_sel),
        .immed  (immed),
        .Rd_sel (Rd_sel),
        .Rm_sel (Rm_sel),
        .Rn_sel (Rn_sel),
        .ula_op (ula_op),
        .Rd_wr  (Rd_wr),
        .dout   (dout)
    );

    // Clock de 10 ns
    always #5 clk = ~clk;

    // VCD para visualização de formas de onda
    initial begin
        $dumpfile("ondas.vcd");
        $dumpvars(0, datapath_tb);   // CORRIGIDO: linha única, nome correto do módulo
    end

    initial begin
        // ---------- Reset ----------
        clk    = 0;
        rst    = 1;
        immed  = 16'h0000;
        Rd_sel = 3'b000;
        Rm_sel = 3'b000;
        Rn_sel = 3'b000;
        Rd_wr  = 0;
        RF_sel = 2'd0;
        ula_op = 4'b0000;

        #10 rst = 0;

        // ---------- Ciclo 1: R3 = 12 (0x000C) ----------
        Rd_wr  = 1;
        Rd_sel = 3'd3;
        immed  = 16'h000C;
        RF_sel = 2'd2;    // seleciona imediato para escrita    

        #10;

        // ---------- Ciclo 2: R4 = 3 (0x0003) ----------
        Rd_sel = 3'd4;
        immed  = 16'h0003;
        RF_sel = 2'd2;   // seleciona imediato para escrita

        #10;
        Rm_sel = 3'd3;        // Rm = R3
        Rn_sel = 3'd4;        // Rn = R4
        ula_op = 4'b0100;     // soma A+B
        Rd_sel = 3'd5;        // escreve em R5
       
        RF_sel = 2'd3;        // I3 = ula_result 

        #10;
        ula_op = 4'b0101;     // subtração A-B = Rm -Rn
        Rd_sel = 3'd5;        // escreve em R5
       
        RF_sel = 2'd3;

        // ---------- Fim ----------
        Rd_wr = 0;
        #20;

        $display("Simulacao concluida.");
        $finish;
    end

endmodule