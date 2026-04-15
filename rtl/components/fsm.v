`timescale 1ns / 1ps

module FSM #(parameter N=16)(
    input            clk      ,
    input            rst      ,
    output           ROM_en   ,
    output           PC_clr   ,
    output           PC_inc   ,
    output           IR_load  ,
    input   reg [N-1:0]  IR_data   ,
    output  reg [N-1:0]  Immed     ,
    output  reg          RAM_sel   ,
    output  reg          RAM_we    ,
    output  reg  [1:0]    RF_sel   ,
    output  reg  [2:0]    Rd_sel   ,
    output  reg           Rd_wr    ,
    output  reg  [2:0]    Rm_sel   ,
    output  reg  [2:0]    Rn_sel   ,
    output  reg  [3:0]    ula_op   
    );


localparam  init        = 4'd0,
            fetch       = 4'd1,
            decode      = 4'd2,
            exec_nop    = 4'd3,
            exec_halt   = 4'd4,
            exec_mov    = 4'd5,
            exec_load   = 4'd6,
            exec_store  = 4'd7,
            exec_ula    = 4'd8;
            
reg [3:0] ps, ns;   


always @(posedge clk or posedge rst)begin
    if(rst)
        ps <= init;
    else
        ps <= ns;
end
// PC = 0
// endreço a ser executada é 0x00
/*

ps <= fetch
PC = 0
PC_inc = 1
IR_load = 1
*/
always @(*)begin
    case(ps)
        init:   ns <= fetch;
        fetch:  ns <= decode;        
        decode: begin
          //  PC_inc = 0; 
            if(IR_data == 16'h0000)
                ns <= exec_nop;
            else if(16'hFFFF)
                ns <= exec_halt;
            else begin
                case(IR_data[15:12])
                    4'b0000: ns = exec_stack;
                    4'b0001: ns = exec_mov;
                    4'b0010: ns = exec_store;
                    4'b0011: ns = exec_load;
                    4'b0100,
                    4'b0101,
                    4'b0110,
                    4'b0111,
                    4'b1000,
                    4'b1001,
                    4'b1010: ns = exec_ula;
                    default: ns = exec_nop;                    
                endcase
            end
        end
        exec_nop   : ns = fetch;
        exec_halt  : ns = exec_halt;
        exec_mov   : ns = fetch;
        exec_load  : ns = fetch;
        exec_store : ns = fetch;
        exec_ula   : ns = init; 
    endcase
end

always @(*)begin
    PC_clr  = 0;
    PC_inc  = 0;
    ROM_en  = 0;    
    IR_load = 0;
    Immed   = 16'h0000;
    RAM_sel = 0;
    RAM_we  = 0;
    RF_sel  = 2'b00;
    Rd_sel  = 3'b000;
    Rd_wr   = 0;
    Rm_sel  = 3'b000;
    Rn_sel  = 4'b0000;
    ula_op  = 4'b0000;
        
    case(ps)
        init: begin
            PC_clr = 1;
        end
        fetch: begin
            PC_inc = 1; 
            ROM_en = 1;
            IR_load  = 1;
        end
        exec_mov: begin
            Immed   = {8'h00, IR_data[7:0]};
            Rm_sel  = IR_data[7:5];
            Rd_sel  = IR_data[10:8];
            RF_sel  = {IR_data[11], 1'b0}; // BIT 11 | 0
            Rd_wr   = 1'b1;
        end

        exec_ula: begin
            RF_sel = 2'b11;
            Rd_wr   = 1'b1;
            ula_op  = IR_data[15:12];
            Rd_sel  = IR_data[10:8];
            Rm_sel  = IR_data[7:5];
            Rn_sel  = IR_data[4:2];
            Immed =  {8'b0, IR_data[4:0]}; 

        end

        exec_store: begin
            RAM_we = 1;
            if(!IR_data[11]) begin // STR [Rm], Rn
                RAM_sel = 0;
                Rn_sel =  IR_data[4:2];
                Rm_sel =  IR_data[7:5];
                
            end else begin
               RAM_sel = 1;         //STR [Rm], #Im
               Rm_sel =  IR_data[7:5];
               Immed =  (IR_data[10:8] << 3) | IR_data[4:0];
            end
        

        end

        exec_load: begin
            RF_sel = 2'b01; //LDR Rd, [Rm]; 
            Rd_sel = IR_data[10:8]; // já está recebendo do mux e assim da ram
            Rm_sel = IR_data[7:5];            
        end

 
        exec_stack: begin    //SP + +; Rd = [SP], POP Rd
            if(!IR_data[15]) { proximo ciclo
                RF_sel = 2'b01
                sp_inc = 1;      // como fazer para incrementar antes, pois só na proxima borda incrementa
                Rd_sel = IR_data[10:8];
            }    // só há leitura


            
        end

        exec_halt: begin
            // No control signals are active in the halt state
        end




    endcase    
    
    
    
    
    
    
end

endmodule


