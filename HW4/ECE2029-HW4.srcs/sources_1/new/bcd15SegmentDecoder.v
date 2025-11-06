`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/13/2025 05:45:09 PM
// Design Name: 
// Module Name: bcd15SegmentDecoder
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


module bcd15SegmentDecoder(
    input A,
    input B,
    input C,
    input D,
    
    output a1,
    output a2,
    output a3,
    output b1,
    output b2,
    output b3,
    output c1,
    output c2,
    output c3,
    output d1,
    output d2,
    output d3,
    output e1,
    output e2,
    output e3
    );
    assign a1 = (!A & B) | (!A & C) | (!A & !C & !D) | (A & !B & !C);
    assign a2 = (!A & !B) | (!B & !C) | (!A & D) | (!A & C);
    assign a3 = (!B & !C & !D) | (A & !B & !C) | (!A & B & D) | (!A & C);
    
    assign b1 = (!C & D) | (!B & !C & !D) | (!A & B & !D);
    assign b2 = (!A & !B & !C & D) | (A & !B & C & D);
    assign b3 = (!A & !C & !D) | (!A & C & D) | (!A & !B & C) | (A & !B & !C) | (A & !C & D);
    
    assign c1 = (!C & !D) | (!A & !D) | (!A & B & !C) | (A & !B & !C) | (!A & !B & C);
    assign c2 = (!C & D) | (B & !C) | (A & B & D) | (!A & !B & C) | (A & !B & !D);
    assign c3 = (!C & !D) | (!A & B) | (!A & C) | (A & !B & D);
    
    assign d1 = (!B & !C & !D) | (!A & C & !D) | (A & B & !C & D);
    assign d2 = (!A & !B & !C & D) | (A & !B & C & D);
    assign d3 = (!A & B) | (A & !C & D) | (!B & !C & !D) | (!A & C & D);
    
    assign e1 = (!A & !B) | (!B & !C) | (!A & !C & D) | (!A & C & !D) | (A & B & C & D);
    assign e2 = (!A & !B) | (!A & !C) | (!A & C & !D) | (A & !B & !D) | (!B & C & !D);
    assign e3 = (!A) | (!B & !C) | (B & C & D);
endmodule
