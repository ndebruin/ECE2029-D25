`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/06/2025 06:04:02 PM
// Design Name: 
// Module Name: fullAdder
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


module fullAdder(
    input A,
    input B,
    input Z,
    output S,
    output C
    );
    wire S1, C1, S2, C2;
    halfAdder adder1(A, B, S1, C1);
    halfAdder adder2(S1, Z, S2, C2);
    assign S = S2;
    assign C = C1 | C2;
endmodule
