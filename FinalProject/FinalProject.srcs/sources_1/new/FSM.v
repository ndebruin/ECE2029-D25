`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/28/2025 02:41:47 PM
// Design Name: 
// Module Name: FSM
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


module FSM(
    input CLK, // 10 ms clock
    
    input RST, // reset timer (0 - normal operation, 1 - reset)
    input PAU, // pause signal (0 - normal operation, 1 - pause/start)
    input REV, // reverse signal (0 - continue, 1 - switch)
    input OFF,  // display signal (0 - continue, 1 - switch) 
    
    // AB:CD:EF
    output [3:0] A,
    output [3:0] B,
    output [3:0] C,
    output [3:0] D,
    output [3:0] E,
    output [3:0] F,
    
    // whether displays are actually inputting
    output displayEnable
    );
    
    // counter variable
    // verilog will synthesize the storage for this.
    reg [18:0] counter = 19'b0000000000000000000;
    
    // state variable.
    // this will be synthesized by verilog into a data storage element, likely a set of D flip-flops
    reg [2:0] state = 3'b010; // start in RUNNING_FORWARD
    
    // states
    /*
    LSB - forward(0) or backward(1)
    middle bit - paused(0) or running (1)
    MSB - normal(0) or reset/off(1) 
    
    000 - PAUSED_FORWARD
    001 - PAUSED_BACKWARD
    010 - RUNNING_FORWARD
    011 - RUNNING_BACKWARD
    100 - RESET
    110 - OFF_FORWARD
    111 - OFF_BACKWARD
    unused: 101 
    */

    /* 
    state transitions are ordered specifically to prioritize inputs in the order:
    highest
        RESET
        PAU
        REV
        OFF
    lowest
    */
     
    /* 
        displayEnable should only go low when state is 110 or 111
        LSB is irrelevent, goes low whenever MSB and middle bit are high
        MSB & middle bit -> disable displayEnable
        displayEnable = !(MSB & middle bit)
    */
    assign displayEnable = !(state[2] & state[1]);
        
    // by using assign, these will be continously updated
    assign F = counter % 10;
    assign E = (counter / 10) % 10;
    assign D = (counter / 100) % 10;
    assign C = (counter / 1000) % 6;
    assign B = (counter / 6000) % 10;
    assign A = (counter / 60000) % 6;
  
    always @(posedge CLK) begin // run FSM on every positive edge of clock
        
        // switch case on the existing state
        case (state)
            3'b000 : begin // in PAUSED_FORWARD
                
                if(RST)begin // state transition to RESET
                    state = 3'b100;
                end
                
                else if(PAU)begin // state transition to RUNNING_FORWARD
                    state = 3'b010; 
                end
                
                else if(REV)begin // state transiton to PAUSED_BACKWARD
                    state = 3'b001;
                end
                               
            end
            3'b001 : begin // in PAUSED_BACKWARD
                
                if(RST)begin // state transition to RESET
                    state = 3'b100;
                end
                
                else if(PAU)begin // state transition to RUNNING_BACKWARD
                    state = 3'b011; 
                end
                
                else if(REV)begin // state transiton to PAUSED_FORWARD
                    state = 3'b000;
                end
                
            end
            3'b010 : begin // in RUNNING_FORWARD
                
                if(RST)begin // state transition to RESET
                    state = 3'b100;
                end
                
                else if(PAU)begin // state transition to PAUSED_FORWARD
                    state = 3'b000;
                end
                
                else if(REV)begin // state transition to RUNNING_BACKWARD
                    state = 3'b011;
                end
                
                else if(OFF)begin // state transition to OFF_FORWARD
                    state = 3'b110;
                end
                
                // this only applies if no inputs are applied
                else if(counter >= 360000)begin // state transition to PAUSED_FORWARD when timer is full (59:59:99)
                    state = 3'b001;
                end
                
                counter <= counter + 1; // iterate counter up
            end
            3'b011 : begin // in RUNNING_BACKWARD
                
                if(RST)begin // state transition to RESET
                    state = 3'b100;
                end
                
                else if(PAU)begin // state transition to PAUSED_BACKWARD
                    state = 3'b001;
                end
                
                else if(REV)begin // state transition to RUNNING_FORWARD
                    state = 3'b010;
                end
                
                else if(OFF)begin // state transition to OFF_BACKWARD
                    state = 3'b111;
                end
                
                // this only applies if no inputs are applied
                else if(counter == 0)begin // state transition to PAUSED_BACKWARD when timer is empty 00:00:00
                    state = 3'b001;
                end
                
                counter <= counter - 1; // iterate counter down
            end
            3'b100 : begin // in RESET
                
                counter <= 19'b0000000000000000000; // reset counter to 0
                
                if(RST)begin // state transition out of RESET to RUNNING_FORWARD
                    state = 3'b010;
                end
            end
            3'b110 : begin // in OFF_FORWARD
                
                if(RST)begin // state transition to RESET
                    state = 3'b100;
                end
                
                else if(PAU)begin // state transition to PAUSED_FORWARD
                    state = 3'b000;
                end
                
                else if(REV)begin // state transition to OFF_BACKWARD
                    state = 3'b111;
                end
                
                else if(OFF)begin // state transition to RUNNING_FORWARD
                    state = 3'b010;
                end
                
                // this only applies if no inputs are applied
                else if(counter >= 360000)begin // state transition to PAUSED_FORWARD when timer is full (59:59:99)
                    state = 3'b001;
                end
                
                // when the display is off, we still iterate the counter up
                counter <= counter + 1;
            end
            3'b111 : begin // in OFF_BACKWARD
                
                if(RST)begin // state transition to RESET
                    state = 3'b100;
                end
                
                else if(PAU)begin // state transition to PAUSED_BACKWARD
                    state = 3'b001;
                end
                
                else if(REV)begin // state transition to OFF_FORWARD
                    state = 3'b110;
                end
                
                else if(OFF)begin // state transition to RUNNING_BACKWARD
                    state = 3'b011;
                end
                
                // this only applies if no inputs are applied
                else if(counter == 0)begin // state transition to PAUSED_BACKWARD when timer is empty (00:00:00)
                    state = 3'b001;
                end
                
                // when the display is off, we still iterate the counter down
                counter <= counter - 1;
            end
            default : begin // safety case to make sure we don't break everything if we get into an illegal state
                state = 3'b100;
            end
        endcase 
    end
endmodule
