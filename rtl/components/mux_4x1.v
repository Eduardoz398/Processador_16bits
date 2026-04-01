`timescale 1ns/1ps

module mux_4x1 #(parameter N = 16) (
    input [N-1:0] I0,
    input [N-1:0] I1,
    input [N-1:0] I2,
    input [N-1:0] I3,
    input [1:0] sel,     
    output reg [N-1:0] Q
);

always @(*) begin
  case(sel)
    2'b00: Q = I0; // Saída da ULA
    2'b01: Q = I1; // Memória de Dados (dout)
    2'b10: Q = I2; // Imediato
    2'b11: Q = I3; // Registrador Rn
  endcase
end   

endmodule