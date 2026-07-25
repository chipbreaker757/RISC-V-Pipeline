`timescale 1ns / 1ps
//`include "Instru_Mem.v"
//`include "Reg_file.v"
//`include "Sign_Extend.v"




module decode_cycle(input clk,rst,RegwriteW,input [31:0] InstrD,PCD,PCPlus4D,ResultW,input [4:0] RDW,output RegwriteE,ResultSrcE,MemWriteE,ALUSrcE,BranchE,output [2:0] ALUControlE,output [31:0] RD1E,RD2E,PCE,ImmExtE,PCPlus4E,output [4:0] RdE,RS1_E,RS2_E);
wire RegwriteD,ALUSrcD,MemWriteD,ResultSrcD;
wire [1:0] ImmSrc;wire [2:0] ALUControlD;
wire [31:0] RD1R,RD2R,Imm_ExtD;
wire BranchD;
wire [1:0] ImmSrcD;
wire [4:0] RdD;
assign RdD=InstrD[11:7];
Control_Unit_Top C1(.Op(InstrD[6:0]),.funct7(InstrD[31:25]),.funct3(InstrD[14:12]),.Regwrite(RegwriteD),.ALUSrc(ALUSrcD),.Memwrite(MemWriteD),.ResultSrc(ResultSrcD),.Branch(BranchD),.ImmSrc(ImmSrcD),.ALUControl(ALUControlD));
Reg_file R4(.clk(clk),.rst(rst),.A1(InstrD[19:15]),.A2(InstrD[24:20]),.A3(RDW),.WD3(ResultW),.WE3(RegwriteW),.RD1(RD1R),.RD2(RD2R));
Sign_Extend lol(.In(InstrD[31:0]),.Immsrc(ImmSrcD),.Imm_Ext(Imm_ExtD));
reg [31:0] RD1Er,RD2Er,PCEr,ImmExtEr,PCPlus4Er;
reg [4:0] RdEr,RS1_DR,RS2_DR;
reg RegwriteEr,ResultSrcEr,MemWriteEr,ALUSrcEr,BranchEr;
reg [2:0] ALUControlEr;
always@(posedge clk or negedge rst) begin
if(rst==1'b0) begin
RD1Er<=32'd0;
RD2Er<=32'd0;
PCEr<=32'd0;
RdEr<=5'd0;
RS1_DR<=5'd0;
RS2_DR<=5'd0;
ImmExtEr<=32'h00000000;
PCPlus4Er<=32'd0;
RegwriteEr<=1'b0;
ResultSrcEr<=1'b0;MemWriteEr<=1'b0;ALUSrcEr<=1'b0;BranchEr<=1'b0;
ALUControlEr=3'b000;
end
else begin
RD1Er<=RD1R;
RD2Er<=RD2R;
PCEr<=PCD;
RdEr<=RdD;
ImmExtEr<=Imm_ExtD;
PCPlus4Er<=PCPlus4D;
RegwriteEr<=RegwriteD;
ResultSrcEr<=ResultSrcD;MemWriteEr<=MemWriteD;ALUSrcEr<=ALUSrcD;BranchEr<=BranchD;
ALUControlEr<=ALUControlD;
RS1_DR<=InstrD[19:15];
RS2_DR<=InstrD[24:20];
end
end
assign RegwriteE=RegwriteEr;
assign ResultSrcE=ResultSrcEr;
assign MemWriteE=MemWriteEr;
assign ALUSrcE=ALUSrcEr;
assign BranchE=BranchEr;
assign ALUControlE=ALUControlEr;
assign RD1E=RD1Er;
assign RD2E=RD2Er;
assign PCE=PCEr;
assign RdE=RdEr;
assign ImmExtE=ImmExtEr;
assign PCPlus4E=PCPlus4Er;
assign RS1_E=RS1_DR;
assign RS2_E=RS2_DR;
endmodule
