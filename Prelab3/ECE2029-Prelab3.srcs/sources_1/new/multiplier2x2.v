`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/06/2025 07:00:53 PM
// Design Name: 
// Module Name: multiplier2x2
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


module multiplier(
    input [1:0] A,
    input [1:0] B,
    output [3:0] Z
    );
    wire C1;
    assign Z[0] = A[0] * B[0];
    fullAdder adder1(A[1]*B[0], A[0]*B[1], 0, Z[1], C1);
    fullAdder adder2(A[1]*B[1], C1, 0, Z[2], Z[3]);
endmodule
