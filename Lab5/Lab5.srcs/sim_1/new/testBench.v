`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/23/2025 11:44:12 AM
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
    reg bit, clk;
    wire oddParity;
    
    always begin
       clk = 0;
       forever #50 clk = !clk;  
    end
    
    initial begin
    bit = 1; #100
    bit = 0; #100
    bit = 1; #100
    bit = 1; #100
    bit = 0; 
    end
    
    oddParityChecker DUT(bit, clk, oddParity);
endmodule
