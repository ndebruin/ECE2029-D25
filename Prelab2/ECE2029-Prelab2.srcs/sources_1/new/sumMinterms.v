`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/01/2025 02:03:58 PM
// Design Name: 
// Module Name: sumMinterms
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


module sumMinterms(
    input A,
    input B,
    input C,
    output Z
    );
    assign Z = ((!A)*B*(!C)) + ((!A)*B*C) + (A*(!B)*(!C)) + (A*B*C);
endmodule
