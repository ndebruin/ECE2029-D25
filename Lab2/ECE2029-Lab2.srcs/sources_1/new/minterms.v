`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/02/2025 11:34:36 AM
// Design Name: 
// Module Name: minterms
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


module minterms(
    input A,
    input B,
    input C,
    input D,
    output F1,
    output F2
    );
    assign F1 = ((!B)*(!D)) | (B*C*D) | ((!A)*C*(!D));
    assign F2 = ((!B)*(!D)) | B*C;
endmodule
