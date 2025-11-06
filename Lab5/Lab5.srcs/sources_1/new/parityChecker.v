`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/23/2025 11:36:12 AM
// Design Name: 
// Module Name: parityChecker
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

module oddParityChecker(
        input bit,
        input clk,
        output reg oddParity = 0
    );
    reg state;
    
    always @(posedge clk) begin
        
        if(bit == 1) begin
            state = 1;
            oddParity <= ~oddParity;
        end
        else begin
            state = 0;
            // don't need to reassign the output as itself
            oddParity <= oddParity;
        end
    end
endmodule
