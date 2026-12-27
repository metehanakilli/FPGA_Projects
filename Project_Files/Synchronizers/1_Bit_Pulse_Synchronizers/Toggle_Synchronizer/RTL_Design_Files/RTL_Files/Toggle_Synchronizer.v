/////////////////////////////////////////////////////////////////////////////////
// Company: //
// Engineer: Metehan Akilli & Mustafa Berkay Akcan
//
// Create Date: 27.12.2026 22:45:16
// Design Name: Toggle Synchronizer
// Module Name: Toggle_Synchronizer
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


module Toggle_Synchronizer (
    input  wire clk_src,                                    // System Clock
    input  wire clk_dst,                                    // Destination Clock
    input  wire rst_src_n,                                  // System Synchronous Reset
    input  wire rst_dst_n,                                  // Destination Synchronous Reset
    input  wire i_pulse,                                    // Input pulse of System
    output wire o_pulse                                     // Synchronized Output Pulse
);

    reg tgl = 1'b0;                                         // Source Domain Feedback Pulse of FF0
    reg signal1;                                            // Output of FF1
    reg signal2;                                            // Output of FF2
    reg signal3;                                            // Output of FF3


    always @(posedge clk_src or negedge rst_src_n)         // Source
        if(!rst_src_n) begin
            tgl <= 1'b0;
        end else begin
            tgl <= tgl ^ i_pulse;                           // XOR Toggle with Input Pulse
        end
    
    always @(posedge clk_dst or negedge rst_dst_n) begin   // Destination
        if(!rst_dst_n) begin
            signal1 <= 1'b0;
            signal2 <= 1'b0;
            signal3 <= 1'b0;
        end else begin
            signal1 <= tgl;
            signal2 <= signal1;
            signal3 <= signal2;
        end   
    end
    assign o_pulse = signal2 ^ signal3;                     // Pulse Output


endmodule