`timescale 1ns / 1ps
`include "mux_fetch.v"
`include "PC.v"
`include "Instru_Mem.v"
`include "adder.v"
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.07.2026 06:16:56
// Design Name: 
// Module Name: fetch_cycle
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


module fetch_cycle(input clk,input rst,input PCSrcE,input [31:0] PCTargetE,output [31:0] InstrD,PCD,PCPlus4D);
wire [31:0] PCF,PCFbar,PCPlus4F,Instru_F;
mux_fetch M2(.a(PCPlus4F),.b(PCTargetE),.sel(PCSrcE),.s(PCFbar));
PC lol(.clk(clk),.rst(rst),.PCNext(PCFbar),.PC(PCF));
Instru_Mem OP(.A(PCF),.rst(rst),.RD(Instru_F));
PCadder lp(.a(PCF),.b(32'd4),.c(PCPlus4F));
reg [31:0] Instr_reg,PCD_reg,PCPlus4D_reg;
always@(posedge clk or negedge rst)
begin
if(~rst) begin
Instr_reg<=32'd0;
PCD_reg<=32'd0;
PCPlus4D_reg<=32'd0;
end
else begin
Instr_reg<=Instru_F;
PCD_reg<=PCF;
PCPlus4D_reg<=PCPlus4F;
end
end
assign InstrD=(rst==1'b0)?32'd0:Instr_reg;
assign PCD=(rst==1'b0)? 32'd0:PCD_reg;
assign PCPlus4D=(rst==1'b0)? 32'd0:PCPlus4D_reg;
endmodule
