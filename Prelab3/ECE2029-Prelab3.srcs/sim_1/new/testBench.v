`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/06/2025 05:54:56 PM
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
//    reg A, B, Z;
//    wire S, C;
    
//    initial begin
//    A = 0; B = 0; Z = 0;
//    #100
//    B = 1;
//    #100
//    B = 0; A =1;
//    #100
//    B = 1;
//    #100
//    B = 0; A = 0; Z = 1;
//    #100
//    B = 1;
//    #100
//    B = 0; A = 1;
//    #100
//    B = 1;
//    end
//    halfAdder DUT(A, B, S, C);
//    fullAdder DUT(A, B, Z, S, C);
//    reg [2:0] A;
//    reg [2:0] B; 
//    wire [2:0] S;
//    reg M;
//    wire C, V;
//    initial begin
//     A = 3'b100;  B = 3'b001; 
//     M = 0;
//    #100
//     A = 3'b101;  B = 3'b001; 
//     M = 1;
//    #100
//    M = 0;
//     A = 3'b010;  B = 3'b010; 
//    #100
//    M = 0;
//     A = 3'b011;  B = 3'b010; 
//    #100
//    M =1;
//     A = 3'b111;  B = 3'b010; 
//    end
//    bit3AddSub DUT(A, B, M, S, C, V);
    reg [1:0] A;
    reg [1:0] B;
    wire [3:0] Z;
    initial begin
    A = 2'b01; B = 2'b00;
    #100
    A = 2'b01; B = 2'b01;
    #100
    A = 2'b10; B = 2'b10;
    #100
    A = 2'b01; B = 2'b11;
    #100
    A = 2'b11; B = 2'b11;
    end
    multiplier DUT(A, B, Z);
    
endmodule
