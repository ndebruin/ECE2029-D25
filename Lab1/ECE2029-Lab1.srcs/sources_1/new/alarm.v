`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: WPI
// Engineer: Nic DeBruin
// 
// Create Date: 03/26/2025 11:11:22 AM
// Design Name: Alarm System
// Module Name: alarm
// Project Name: ECE2029-Lab1 
// Target Devices: Basys 3 FPGA Dev Board
// Tool Versions: 
// Description: This is just lab 1.
// 
// Dependencies: none
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module alarm(
    input A,
    input B,
    input C,
    output Z
    );
    assign Z = (B|C)*A;
endmodule
