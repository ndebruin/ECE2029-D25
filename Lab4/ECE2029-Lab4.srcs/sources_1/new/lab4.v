`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/14/2025 05:06:12 PM
// Design Name: 
// Module Name: lab4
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



module decoder_2to4 (
    input [1:0] in,
    output out00,    // Output for input 00
    output out01,    // Output for input 01
    output out10,    // Output for input 10
    output out11     // Output for input 11
);
    assign out00 = !in[1] & !in[0];
    assign out01 = !in[1] & in[0];
    assign out10 = in[1] & !in[0];
    assign out11 = in[1] & in[0];
endmodule


//  /*
module comparator(
    input [1:0] A,
    input [1:0] B,
    output G,
    output E,
    output L
    );
    wire a00, a01, a10, a11, b00, b01, b10, b11;
    // turn A & B into 4 decoded values
    decoder_2to4 aDecoder(A, a00, a01, a10, a11);
    decoder_2to4 bDecoder(B, b00, b01, b10, b11);
    
    // create partitions for later checks
    wire aTop2 = a10 | a11;
    wire aTop3 = aTop2 | a01;
    wire bBottom2 = b00 | b01;
    wire bBottom3 = bBottom2 | b10;
    
    // check if a is greater than b for each of these sets
    wire aGreater00 = aTop3 & b00;
    wire aGreater01 = aTop2 & bBottom2;
    wire aGreater10 = a11 & bBottom3;
    
    assign G = aGreater00 | aGreater01 | aGreater10;
    
    assign E = (a00 & b00) | (a01 & b01) | (a10 & b10) | (a11 & b11);
    
    assign L = (!G & !E);
    
endmodule
//  */

module majority(
    input A,
    input B,
    input C, 
    output Z 
    );
    assign Z = (!A & B & C) | (A & B) | (A & C);

endmodule


module bcdTo7Segment(
    input [3:0] bcd,
    output a,
    output b,
    output c,
    output d,
    output e,
    output f,
    output g
    );
    // make my life easier
    wire A = bcd[3];
    wire B = bcd[2];
    wire C = bcd[1];
    wire D = bcd[0];
    
    assign a = (!A & B) | (!A & C) | (A & !B & !C) | (!B & !C & !D);
    assign b = (!A & !B) | (!B & !C) | (!A & !C & !D) | (!A & C & D);
    assign c = (!A & B) | (!B & !C) | (!A & C & D);
    assign d = (!B & !C & !D) | (A & !B & !C) | (!A & !B & C) | (!A & C & !D) | (!A & B & !C & D);
    assign e = (!B & !C & !D) | (!A & C & !D);
    assign f = (A & !B & !C) | (!A & !C & !D) | (!A & B & !D) | (!A & B & !C);
    assign g = (A & !B & !C) | (!A & B & !C) | (!A & !B & C) | (!A & C & !D);
    
endmodule