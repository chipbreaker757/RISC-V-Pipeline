`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.07.2026 21:36:21
// Design Name: 
// Module Name: ALU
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

module ALU(A,B,Result,ALUControl,Zero);

    input [31:0]A,B;
    input [2:0]ALUControl;
    output Zero;
    output [31:0]Result;
    assign Result = (ALUControl == 3'b000) ? A+B:
                           (ALUControl == 3'b001) ? A-B:
                           (ALUControl == 3'b010) ? A & B :
                           (ALUControl == 3'b011) ? A | B :
                           (ALUControl == 3'b101) ? A^B:
                           (ALUControl == 3'b110) ? A~^B:
                           (ALUControl == 3'b111) ? ~(A&B):
                           32'b0;
    assign Zero = &(~Result);
endmodule