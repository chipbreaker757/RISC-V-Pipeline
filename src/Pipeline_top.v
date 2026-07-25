`timescale 1ns / 1ps


module Pipeline_top(input clk,rst);
wire PCSrcE,RegwriteW,RegwriteE,ALUSrcE,MemwriteE,ResultSrcE,BranchE,RegwriteM,MemwriteM,ResultSrcM,ResultSrcW;
wire [2:0] ALUControlE;
wire [4:0] RDW;wire [4:0] RdM,RdE;wire [4:0] RS1_E,RS2_E;
wire [1:0] ForwardAE,ForwardBE;
wire [31:0] ALUResultW,ReadDataW,PCTargetE,InstrD,PCD,PCPlus4D,ResultW,RD1E,RD2E,ImmExtE,PCE,PCPlus4E,PCPlus4M,WriteDataM,ALUResultM,PCPlus4W;
fetch_cycle f1(.clk(clk),.rst(rst),.PCSrcE(PCSrcE),.PCTargetE(PCTargetE),.InstrD(InstrD),.PCD(PCD),.PCPlus4D(PCPlus4D));
decode_cycle d9(.clk(clk),.rst(rst),.RegwriteW(RegwriteW),.RS1_E(RS1_E),.RS2_E(RS2_E),
.InstrD(InstrD),.PCD(PCD),.PCPlus4D(PCPlus4D),.ResultW(ResultW),.RDW(RDW),
.RegwriteE(RegwriteE),.ResultSrcE(ResultSrcE),.MemWriteE(MemwriteE),.ALUSrcE(ALUSrcE),.BranchE(BranchE),
.ALUControlE(ALUControlE),
.RD1E(RD1E),.RD2E(RD2E),.PCE(PCE),.RdE(RdE),.ImmExtE(ImmExtE),.PCPlus4E(PCPlus4E));
execute_cycle e7(.clk(clk),.ForwardA_E(ForwardAE),.ForwardB_E(ForwardBE),.rst(rst),.ResultW(ResultW),.RegwriteE(RegwriteE),.ResultSrcE(ResultSrcE),.MemWriteE(MemwriteE),.PCSrcE(PCSrcE),.ALUSrcE(ALUSrcE),.BranchE(BranchE),
.ALUControlE(ALUControlE),.RD1E(RD1E),.RD2E(RD2E),.PCE(PCE),.RdE(RdE),.PCTargetE(PCTargetE),
.ImmExtE(ImmExtE),.PCPlus4E(PCPlus4E),.RegwriteM(RegwriteM),.ResultSrcM(ResultSrcM),.MemWriteM(MemwriteM),
.ALUResultM(ALUResultM),.WriteDataM(WriteDataM),.RdM(RdM),.PCPlus4M(PCPlus4M));
memory_cycle m8(.clk(clk),.rst(rst),.RegwriteM(RegwriteM),.ResultSrcM(ResultSrcM),.MemWriteM(MemwriteM),.ALUResultM(ALUResultM),.WriteDataM(WriteDataM),.RdM(RdM),.PCPlus4M(PCPlus4M),.RegwriteW(RegwriteW),.ResultSrcW(ResultSrcW),.RdW(RDW),
.ReadDataW(ReadDataW),.PCPlus4W(PCPlus4W),.ALUResultW(ALUResultW));
writeback_cycle w9(.clk(clk),.rst(rst),
.ReadDataW(ReadDataW),.PCPlus4W(PCPlus4W),.ALUResultW(ALUResultW),.ResultSrcW(ResultSrcW),.ResultW(ResultW));
hazard_unit h4(.rst(rst),.RegwriteM(RegwriteM),.RegwriteW(RegwriteW),.RD_M(RdM),.RD_W(RDW),.RS1_E(RS1_E),.RS2_E(RS2_E),.ForwardAE(ForwardAE),.ForwardBE(ForwardBE));





endmodule
