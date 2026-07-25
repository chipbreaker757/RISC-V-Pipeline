`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.07.2026 21:42:38
// Design Name: 
// Module Name: main_decoder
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


module main_decoder(input [6:0] op,input zero,output branch,ResultSrc,Memwrite,ALUSrc,output [1:0] Immsrc,output Regwrite,output [1:0] ALUOp);
assign Regwrite=(op==7'b0000011 | op==7'b0110011) ? 1'b1:1'b0;
assign ALUSrc=(op==7'b0000011 | op==7'b0100011) ? 1'b1:1'b0;
assign Memwrite=(op==7'b0100011) ? 1'b1:1'b0;
assign ResultSrc=(op==7'b0000011) ? 1'b1:1'b0;
assign branch=(op==7'b1100011) ?1'b1:1'b0;
assign Immsrc=(op==7'b0100011)?2'b01:(op==7'b1100011)?2'b10:2'b00;
assign ALUOp=(op==7'b1100011)?2'b01:(op==7'b0110011)?2'b10:2'b00;
endmodule
