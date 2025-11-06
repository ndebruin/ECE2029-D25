`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/08/2025 12:08:05 PM
// Design Name: 
// Module Name: halfAdder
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


module halfAdder(
    input A0,
    input A1,
    output S,
    output C
    );
    assign S = A0 ^ A1;
    assign C = A0 & A1;
endmodule

module fullAdder(
    input A,
    input B,
    input Z,
    output S,
    output C
    );
    wire S1, C1, S2, C2;
    halfAdder adder1(A, B, S1, C1);
    halfAdder adder2(S1, Z, S2, C2);
    assign S = S2;
    assign C = C1 | C2;
endmodule

module adderBCD(
    input [3:0] A,
    input [3:0] B,
    output [3:0] Z1,
    output [3:0] Z2
    );
    
    // Z2 will only ever store 0 or 1 in BCD, 
    // but is stored as a 4 bit vector to satisfy the lab requirements
    // it also makes it easy to show in the scope trace
    // need to drive the other bits tho
    assign Z2[1] = 0;
    assign Z2[2] = 0;
    assign Z2[3] = 0;
    
    // first do a basic 4 bit adder into a temp buffer
    wire C0, C1, C2;
    wire [4:0] rawZ;
    fullAdder adder1(A[0], B[0], 0, rawZ[0], C0);
    fullAdder adder2(A[1], B[1], C0, rawZ[1], C1);
    fullAdder adder3(A[2], B[2], C1, rawZ[2], C2);
    fullAdder adder4(A[3], B[3], C2, rawZ[3], rawZ[4]);
    
    // check if we need to issue a correction
        // carry bit Z2[0] is set (covers 5 digit) [16-18 decimal]
        // or Z1 > 9 (covers 11xx & 1010 & 1011)[10-15 decimal]
    wire correctionNeeded = rawZ[4] | (rawZ[3] & (rawZ[2] | rawZ[1]));
       
    // create another version for correction
    // if needed, correct it to the first BCD + 6 decimal
    // if not, just pass thru
    
//    wire [4:0] correctedZ = correctionNeeded ? (rawZ[3:0] + 6) : rawZ[3:0];
    wire [3:0] correctedZ;
    
    wire correctionC1, correctionC2;
    assign correctedZ[0] = rawZ[0];
    halfAdder correctionAdder1(rawZ[1], correctionNeeded, correctedZ[1], correctionC1);
    fullAdder correctionAdder2(rawZ[2], correctionNeeded, correctionC1, correctedZ[2], correctionC2);
    assign correctedZ[3] = rawZ[3] ^ correctionC2;
        
    // move data to output registers
    assign Z1 = correctedZ;
    assign Z2[0] = correctionNeeded;
    
endmodule 
