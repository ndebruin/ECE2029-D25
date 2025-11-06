`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/23/2025 10:19:57 AM
// Design Name: 
// Module Name: Latches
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

///*
module SRLatch(
        input S,
        input R, 
        output reg Q,
        output Qnot
    );
    assign Qnot = ~Q;

    always @ (S or R) begin
        if (S && R)
            Q = 1'bx;       // Invalid state
        else if (S)
            Q = 1'b1;       // Set
        else if (R)
            Q = 1'b0;       // Reset
    end
endmodule
//*/

///*
module DFlipFlop(
        input D,
        input CLK,
        output reg Q
    );
    always @(posedge CLK) begin
        Q <= D;
    end
endmodule
//*/

///*
module DFlipFlopEnable(
        input D,
        input CLK,
        input EN,
        output reg Q
    );
    always @(posedge CLK) begin
        if(EN) begin
            Q <= D;
        end
    end
endmodule
//*/

///*
module JKFlipFlop(
        input J,
        input K,
        input CLK,
        output reg Q
    );
    always @(posedge CLK) begin
        if( J & K ) begin
            Q <= !Q;
        end
        if ( J & !K ) begin
            Q <= 1;
        end
        if ( !J & K ) begin
            Q <= 0;
        end
        if ( !J & !K ) begin
            Q <= Q;
        end
    end
endmodule
//*/