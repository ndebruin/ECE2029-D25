`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/06/2025 06:22:31 PM
// Design Name: 
// Module Name: 3bitAddSub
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


module bit3AddSub(
    input [2:0] A,
    input [2:0] B,
    input M,
    output [2:0] S,
    output C,
    output V
    );
    wire C1, C2;
    fullAdder adder1(A[0], B[0]^M, M, S[0], C1);
    fullAdder adder2(A[1], B[1]^M, C1, S[1], C2);
    fullAdder adder3(A[2], B[2]^M, C2, S[2], C);
    assign V = C2 ^ C;
endmodule
