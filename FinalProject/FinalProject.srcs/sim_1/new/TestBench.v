`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/02/2025 12:08:39 AM
// Design Name: 
// Module Name: TestBench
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


module TestBench(
    );
    // inputs
    reg CLK, RESET, PAU, REV, OFF;
    
    // outputs for each of the 6 7segments
    /*
      _a
    f| |b
      _g
    e| |c
      _d
    */
    wire Aa, Ab, Ac, Ad, Ae, Af, Ag;
    wire Ba, Bb, Bc, Bd, Be, Bf, Bg;
    wire Ca, Cb, Cc, Cd, Ce, Cf, Cg;
    wire Da, Db, Dc, Dd, De, Df, Dg;
    wire Ea, Eb, Ec, Ed, Ee, Ef, Eg;
    wire Fa, Fb, Fc, Fd, Fe, Ff, Fg;
    
    Stopwatch stopwatch(CLK, RESET, PAU, REV, OFF, 
                        Aa, Ab, Ac, Ad, Ae, Af, Ag,
                        Ba, Bb, Bc, Bd, Be, Bf, Bg,
                        Ca, Cb, Cc, Cd, Ce, Cf, Cg,
                        Da, Db, Dc, Dd, De, Df, Dg, 
                        Ea, Eb, Ec, Ed, Ee, Ef, Eg,
                        Fa, Fb, Fc, Fd, Fe, Ff, Fg
                        );
    // all comments make the conversion to make picoseconds into microseconds when talking about time
    initial begin
    CLK = 0;
    RESET = 0;
    PAU = 0;
    REV = 0;
    OFF = 0;
    // let run up to 10 seconds
    #10000
    // turn off display
    OFF = 1; #10
    OFF = 0; #49990
    // pause at 1 minute
    PAU = 1; #10
    PAU = 0; #100
    // reverse pause
    REV = 1; #10
    REV = 0; #100
    // start
    PAU = 1; #10
    PAU = 0; #10000
    // turn display off @ 50 seconds
    OFF = 1; #10
    OFF = 0; #9990
    // turn display on @ 40 seconds
    OFF = 1; #10
    OFF = 0; #9990
    // reset at 30 seconds
    RESET = 1; #10
    RESET = 0; #100
    // wait a 100ms before restarting, so that it can be shown to be in the reset state
    RESET = 1; #10
    RESET = 0; #10000
    $finish;
    end 
 
    // run our clock signal              
    always begin
       CLK = 0;
       forever #5 CLK = !CLK;  
    end               

    
endmodule
