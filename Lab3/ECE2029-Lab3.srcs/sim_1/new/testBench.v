`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/08/2025 12:37:29 PM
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
    reg A0, A1, Cin;
    wire S, Cout;
    
    fullAdder DUTfullAdder(A0, A1, Cin, S, Cout);
    
    initial begin
    A0 = 0; A1 = 0; Cin = 0; #100
    A0 = 1; A1 = 0; Cin = 0; #100
    A0 = 0; A1 = 1; Cin = 0; #100
    A0 = 1; A1 = 1; Cin = 0; #100
    A0 = 0; A1 = 0; Cin = 1; #100
    A0 = 1; A1 = 0; Cin = 1; #100
    A0 = 0; A1 = 1; Cin = 1; #100
    A0 = 1; A1 = 1; Cin = 1;
    end
    
    
    reg [3:0] A;
    reg [3:0] B;
    wire [3:0] Z1;
    wire [3:0] Z2;
    
    adderBCD DUTadderBCD(A, B, Z1, Z2);
    
    initial begin
    A = 3; B = 5; #100
    A = 2; B = 4; #100
    A = 1; B = 9; #100
    A = 8; B = 6; #100
    A = 7; B = 0;
    end
    
endmodule
