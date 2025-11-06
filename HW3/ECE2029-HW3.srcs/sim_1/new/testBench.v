`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/06/2025 03:34:55 PM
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
    reg D, C, B, A;
    wire W, X, Y, Z;
    
    initial begin
        A = 0; B = 0; C = 0; D = 0;
        #50 A = 1;
        #50 A = 0; B = 1;
        #50 A = 1;
        #50 A = 0; B = 0; C = 1;
        #50 A = 1;
        #50 A = 0; B = 1;
        #50 A = 1;
        #50 A = 0; B = 0; C = 0; D = 1;
        #50 A = 1;
        #50 A = 0; B = 1;
        #50 A = 1;
        #50 A = 0; B = 0; C = 1;
        #50 A = 1;
        #50 A = 0; B = 1;
        #50 A = 1;
    end
    
    excess3Encoder DUT(A, B, C, D, W, X, Y, Z);
    
endmodule
