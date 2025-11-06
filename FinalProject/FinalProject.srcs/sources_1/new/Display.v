`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: WPI
// Engineer: Nic DeBruin
// 
// Create Date: 04/28/2025 02:21:21 PM
// Design Name: 
// Module Name: 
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




module bcdTo7Segment(
    input [3:0] bcd,
    input enable,
    output a,
    output b,
    output c,
    output d,
    output e,
    output f,
    output g
    );
    // makes my life easier
    wire A = bcd[3];
    wire B = bcd[2];
    wire C = bcd[1];
    wire D = bcd[0];
    
    // logic beyond `enable &` is derived in lab 4
    assign a = enable & ( (!A & B) | (!A & C) | (A & !B & !C) | (!B & !C & !D) );
    assign b = enable & ( (!A & !B) | (!B & !C) | (!A & !C & !D) | (!A & C & D) );
    assign c = enable & ( (!A & B) | (!B & !C) | (!A & C & D) );
    assign d = enable & ( (!B & !C & !D) | (A & !B & !C) | (!A & !B & C) | (!A & C & !D) | (!A & B & !C & D) );
    assign e = enable & ( (!B & !C & !D) | (!A & C & !D) );
    assign f = enable & ( (A & !B & !C) | (!A & !C & !D) | (!A & B & !D) | (!A & B & !C) );
    assign g = enable & ( (A & !B & !C) | (!A & B & !C) | (!A & !B & C) | (!A & C & !D) );
endmodule


