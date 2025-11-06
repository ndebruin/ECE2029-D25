`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/23/2025 10:44:19 AM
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
    /*
    // SR latch test bench
    reg S, R;
    wire Q, Qnot;

    initial begin
    S = 0; R = 0; #10;  // Hold
    S = 1; R = 0; #10;  // Set
    S = 0; R = 0; #10;  // Hold
    S = 0; R = 1; #10;  // Reset
    S = 0; R = 0; #10;  // Hold
    S = 1; R = 1; #10;  // Invalid (both set)
    end
    
    SRLatch latchSR (S, R, Q, Qnot);
    */    

    // D flip flop
    /*
    reg D, clk;
    wire Q;

    DFlipFlop flipFlopD (D, clk, Q);

    // clock it
    initial begin
    clk = 0;
        forever #5 clk = ~clk;  // 10ns clock period
    end

    // data
    initial begin
    D = 0; #10;
    D = 1; #10;
    D = 0; #10;
    D = 1; #10;
    D = 1; #10;
    end
    */
    
    
    // D flip flop with enable
    /*
    reg D, clk, EN;
    wire Q;

    DFlipFlopEnable enableFlipFlopD (D, clk, EN, Q);

    // clock it
    initial begin
    clk = 0;
        forever #5 clk = ~clk;  // 10ns clock period
    end

    // data
    initial begin
    EN = 0; D = 0; #10;
    EN = 0; D = 1; #10;
    EN = 1; D = 0; #10;
    EN = 1; D = 1; #10;
    EN = 1; D = 1;
    end
    */
    
    
    // JK Flip flop
//    /*
    reg J, K, clk;
    wire Q;

    JKFlipFlop flipFlopJK(J, K, clk, Q);

    // clock it
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // data
    initial begin       
    J = 0; K = 0; #10; // Hold
    J = 1; K = 0; #10; // Set
    J = 0; K = 1; #10; // Reset
    J = 1; K = 1; #10; // Toggle
    J = 1; K = 1; #10; // Toggle again
    end
//    */
endmodule
