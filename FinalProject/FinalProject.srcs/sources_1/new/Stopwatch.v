`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/02/2025 01:11:52 AM
// Design Name: 
// Module Name: Stopwatch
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


module Stopwatch(
    input CLK, // 10 ms clock
    
    input RST, // reset timer (0 - normal operation, 1 - reset)
    input PAU, // pause signal (0 - normal operation, 1 - pause/start)
    input REV, // reverse signal (0 - continue, 1 - switch)
    input OFF,  // display signal (0 - continue, 1 - switch)
    
    // AB:CD:EF
    // abcdefg are the 7 segments of the display
    /*
      _a
    f| |b
      _g
    e| |c
      _d
    */
    output Aa, Ab, Ac, Ad, Ae, Af, Ag,
    output Ba, Bb, Bc, Bd, Be, Bf, Bg,
    output Ca, Cb, Cc, Cd, Ce, Cf, Cg,
    output Da, Db, Dc, Dd, De, Df, Dg,
    output Ea, Eb, Ec, Ed, Ee, Ef, Eg,
    output Fa, Fb, Fc, Fd, Fe, Ff, Fg
    );
    
    // AB:CD:EF
    // these get used for internal connections between the subModules
    wire [3:0] A, B, C, D, E, F;
    wire displayEnable;
    
    // FSM submodule that runs the actual state logic
    FSM stateMachine(CLK, RST, PAU, REV, OFF, A, B, C, D, E, F, displayEnable);
    
    // converts BCD digits from FSM to 7 segment drivers
    bcdTo7Segment A7Segment(A, displayEnable, Aa, Ab, Ac, Ad, Ae, Af, Ag);
    bcdTo7Segment B7Segment(B, displayEnable, Ba, Bb, Bc, Bd, Be, Bf, Bg);
    bcdTo7Segment C7Segment(C, displayEnable, Ca, Cb, Cc, Cd, Ce, Cf, Cg);
    bcdTo7Segment D7Segment(D, displayEnable, Da, Db, Dc, Dd, De, Df, Dg);
    bcdTo7Segment E7Segment(E, displayEnable, Ea, Eb, Ec, Ed, Ee, Ef, Eg);
    bcdTo7Segment F7Segment(F, displayEnable, Fa, Fb, Fc, Fd, Fe, Ff, Fg); 
endmodule
