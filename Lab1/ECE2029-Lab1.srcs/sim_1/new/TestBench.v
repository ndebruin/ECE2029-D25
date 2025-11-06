`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/26/2025 11:28:00 AM
// Design Name: 
// Module Name: TestBench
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


module TestBench(

    );
    reg A, B, C;
    wire Z;
    
    initial begin
    A = 0;
    B = 0;
    C = 0;
    #100;
    C = 1;
    #100;
    C = 0;
    B = 1;
    #100;
    C = 1;
    #100;
    A = 1;
    B = 0;
    C = 0;
    #100;
    C = 1;
    #100;
    C = 0;
    B = 1;
    #100;
    C = 1;
    end
    alarm DUT(A,B,C,Z);
endmodule
