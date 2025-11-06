`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/01/2025 02:07:00 PM
// Design Name: 
// Module Name: testBench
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


module testBench(

    );
    reg A, B, C;
    wire Z;
    
    initial begin
    A = 0;
    B = 0;
    C = 0;
    #100
    C = 1;
    #100
    C = 0;
    B = 1;
    #100
    C = 1;
    #100
    C = 0;
    B = 0;
    A = 1;
    #100
    C = 1;
    #100
    C = 0;
    B = 1;
    #100
    C = 1;
    end
    sumMinterms DUT(A,B,C,Z);
endmodule
