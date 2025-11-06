`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/06/2025 03:31:38 PM
// Design Name: 
// Module Name: excess3Encoder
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


module excess3Encoder(
    input A,
    input B,
    input C,
    input D,
    output W,
    output X,
    output Y,
    output Z
    );
    assign W = (!D * C * A) | (!D * C * B) | (D * !C * !B);
    assign X = (!B * !A * C) | (A * !C) | (B * !C * !D);
    assign Y = (!B * !A) | (B * A);
    assign Z = (!B * !A) | (!D * !A);
endmodule
