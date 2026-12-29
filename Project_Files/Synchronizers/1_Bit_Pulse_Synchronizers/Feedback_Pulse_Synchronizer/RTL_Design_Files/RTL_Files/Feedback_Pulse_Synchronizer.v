/////////////////////////////////////////////////////////////////////////////////
// Company: //
// Engineer: Metehan Akilli & Mustafa Berkay Akcan
//
// Create Date: 27.12.2026 22:45:16
// Design Name: Feedback_Pulse_Synchronizer
// Module Name: Feedback_Pulse_Synchronizer
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// Fast Clock Domain to Slow Clock Domain Synchronizer. 
// It is designed to synchronize a toggle signal from a fast clock domain to a slow clock domain. 
// The output signal will be synchronized with the slow clock domain.
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
/////////////////////////////////////////////////////////////////////////////////

 
module Feedback_Pulse_Synchronizer (
    input  wire clk_src,                                    // System Clock
    input  wire clk_dst,                                    // Destination Clock
    input  wire rst_src_n,                                  // System Synchronous Reset ACTIVE_LOW
    input  wire rst_dst_n,                                  // Destination Synchronous Reset ACTIVE_LOW
    input  wire i_pulse,                                    // Input pulse of System
    output wire o_busy,                                     // BUSY PULSE FOR CONTROL
    output wire o_pulse                                     // Synchronized Output Pulse
);

    parameter TRUE = 1'b1 ;
    parameter FALSE = 1'b0 ;
    
    reg request;
    reg signal1;
    reg signal2;
    reg signal3;

    wire ack_s;
    wire o_mux1;
    wire o_mux2;
    

    FF_Synchronizer DST_FF(
    .clk(clk_src),
    .rst_n(rst_src_n),
    .i_signal(signal2),
    .o_signal(ack_s)
    );

    assign o_busy = ack_s | request;
    assign o_pulse = signal2 & !signal3;

    assign o_mux1 = (ack_s == TRUE)   ? FALSE : request;
    assign o_mux2 = (i_pulse == TRUE) ? TRUE  : o_mux1;

//////////////////////////SOURCE CLOCK DOMAIN///////////////////////////
    always @(posedge clk_src or negedge rst_src_n) begin
        if(!rst_src_n) begin
            request <= 1'b0;
        end else begin
            request <= o_mux2;
        end
    end
    
//////////////////////////DESTINATION CLOCK DOMAIN//////////////////////
    always @(posedge clk_dst or negedge rst_dst_n) begin
        if(!rst_dst_n) begin
            signal1 <= FALSE;
            signal2 <= FALSE;
            signal3 <= FALSE;
        end else begin
            signal1 <= request;
            signal2 <= signal1;
            signal3 <= signal2;            
        end
    end



endmodule