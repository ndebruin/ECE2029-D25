`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/14/2025 05:25:14 PM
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
    
    // test comparator
//    /*  
    reg [1:0] compA, compB;
    wire G, E, L;
    comparator Comparator(compA, compB, G, E, L);
    
    initial begin
    compA = 0; compB = 0; #50
    compA = 1; compB = 0; #50
    compA = 2; compB = 0; #50
    compA = 3; compB = 0; #50
    compA = 2; compB = 1; #50
    compA = 3; compB = 1; #50
    compA = 3; compB = 2; #50
    compA = 3; compB = 3; #50
    compA = 2; compB = 3; #50
    compA = 1; compB = 3; #50
    compA = 0; compB = 3; #50
    compA = 2; compB = 2; #50
    compA = 1; compB = 2; #50
    compA = 0; compB = 2; #50
    compA = 1; compB = 1; #50
    compA = 0; compB = 1;
    end
//    */
    
    // test majority
    /*
    reg A, B, C;
    wire Z;
    majority Majority(A, B, C, Z);
    
    initial begin
    A = 0; B = 0; C = 0; #100
    A = 0; B = 0; C = 1; #100
    A = 0; B = 1; C = 0; #100
    A = 0; B = 1; C = 1; #100
    A = 1; B = 0; C = 0; #100
    A = 1; B = 0; C = 1; #100
    A = 1; B = 1; C = 0; #100
    A = 1; B = 1; C = 1;
    end
     */
    
    /*
    // test BCD -> 7 Segment decoder
    reg [3:0] A;
    wire a, b, c, d, e, f, g;
    bcdTo7Segment BCDTo7Segment(A, a, b, c, d, e, f, g);
    
    initial begin
    A = 0; #100
    A = 1; #100
    A = 2; #100
    A = 3; #100
    A = 4; #100
    A = 5; #100
    A = 6; #100
    A = 7; #100
    A = 8; #100
    A = 9;
    end
    */

endmodule
