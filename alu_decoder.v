`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.07.2026 22:22:50
// Design Name: 
// Module Name: alu_decoder
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module alu_decoder(input [1:0] ALUOp,input [6:0] op5,input [2:0]funct3,input [6:0] funct7,output [2:0] ALUControl);
wire [1:0] concatenation;
assign concatenation={op5&funct7};
assign ALUControl=(ALUOp==2'b00)? 3'b000:
                  (ALUOp==2'b01)? 3'b001:
                  ((ALUOp==2'b10)&(funct3==3'b000)&(concatenation!=2'b11))? 3'b000:
                  (ALUOp==2'b10)&(funct3==3'b000)&(concatenation==2'b11)? 3'b001:
                  (ALUOp==2'b10)&(funct3==3'b010)? 3'b101:
                  (ALUOp==2'b10)&(funct3==3'b110)? 3'b011:
                  (ALUOp==2'b10)&(funct3==3'b111)? 3'b010:3'b000;
endmodule
