`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/02/2025 11:38:46 AM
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


module testBench;
    reg A, B, C, D;
    wire F1, F2;
    
    initial begin
        A = 0; B = 0; C = 0; D = 0;
        #10 D = 1;
        #10 D = 0; C = 1;
        #10 D = 1;
        #10 D = 0; C = 0; B = 1;
        #10 D = 1;
        #10 D = 0; C = 1;
        #10 D = 1;
        #10 D = 0; C = 0; B = 0; A = 1;
        #10 D = 1;
        #10 D = 0; C = 1;
        #10 D = 1;
        #10 D = 0; C = 0; B = 1;
        #10 D = 1;
        #10 D = 0; C = 1;
        #10 D = 1;
    end
    
    minterms DUT(A, B, C, D, F1, F2);
endmodule
