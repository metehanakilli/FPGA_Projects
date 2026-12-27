/////////////////////////////////////////////////////////////////////////////////
// Company: //
// Engineer: Metehan Akilli
// 
// Create Date: 27.12.2026 22:45:16
// Design Name: 2FF_Synchronizer 
// Module Name: 2FF_Synchronizer
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// DESIGNED FOR MAKE EXTERNAL SIGNALS SYNCHRONOUS WITH SYSTEM CLOCK.
// 
// Dependencies: 
// 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
/////////////////////////////////////////////////////////////////////////////////


module 2FF_Synchronizer (
    input wire clk,
    input wire rst_n,
    input wire i_data,
    output wire o_data
    );

reg 