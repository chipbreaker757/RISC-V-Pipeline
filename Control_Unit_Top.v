`timescale 1ns / 1ps
`include "main_decoder.v"
`include "alu_decoder.v"
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.07.2026 22:03:58
// Design Name: 
// Module Name: Control_Unit_Top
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


module Control_Unit_Top(input [6:0] Op,funct7,input [2:0] funct3,output Regwrite,ALUSrc,Memwrite,ResultSrc,Branch,output [1:0] ImmSrc,output [2:0] ALUControl);
wire [1:0] ALUOp;
main_decoder d1(.op(Op),.zero(),.ResultSrc(ResultSrc),.Memwrite(Memwrite),.ALUSrc(ALUSrc),.Immsrc(ImmSrc),.Regwrite(Regwrite),.branch(Branch),.ALUOp(ALUOp));
alu_decoder s2(.ALUOp(ALUOp),.op5(Op),.funct3(funct3),.funct7(funct7),.ALUControl(ALUControl));




endmodule
