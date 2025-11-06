`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/13/2025 05:56:22 PM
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
    
    reg A, B, C, D;
    wire a1, a2, a3, b1, b2, b3, c1, c2, c3, d1, d2, d3, e1, e2, e3;
    
    bcd15SegmentDecoder DUT(A, B, C, D, a1, a2, a3, b1, b2, b3, c1, c2, c3, d1, d2, d3, e1, e2, e3);
    
    initial begin
    D = 0; C = 0; B = 0; A = 0; #50
    D = 1; C = 0; B = 0; A = 0; #50
    D = 0; C = 1; B = 0; A = 0; #50
    D = 1; C = 1; B = 0; A = 0; #50
    D = 0; C = 0; B = 1; A = 0; #50
    D = 1; C = 0; B = 1; A = 0; #50
    D = 0; C = 1; B = 1; A = 0; #50
    D = 1; C = 1; B = 1; A = 0; #50
    D = 0; C = 0; B = 0; A = 1; #50
    D = 1; C = 0; B = 0; A = 1; #50
    D = 0; C = 1; B = 0; A = 1; #50
    D = 1; C = 1; B = 0; A = 1; #50
    D = 0; C = 0; B = 1; A = 1; #50
    D = 1; C = 0; B = 1; A = 1; #50
    D = 0; C = 1; B = 1; A = 1; #50
    D = 1; C = 1; B = 1; A = 1; 
    end
endmodule
