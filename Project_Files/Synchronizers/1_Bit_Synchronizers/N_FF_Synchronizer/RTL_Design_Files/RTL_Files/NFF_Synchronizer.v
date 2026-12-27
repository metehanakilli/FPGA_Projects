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
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
/////////////////////////////////////////////////////////////////////////////////


module NFF_Synchronizer #(
    parameter integer FF_NUM = 3 //N=3 
)(
    input wire clk,
    input wire rst_n,
    input wire din,
    output ddout   
);

    wire [FF_NUM:0] dout; 
    assign dout[0] = din;

    genvar i;
    for(i=0 ; i<FF_NUM ; i=i+1) begin
        FF_Unit  aradaki_FFler(
            .clk    (clk),
            .rst_n  (rst_n),
            .din    (dout[i]),
            .dout   (dout[i+1])
        );
    end
    
    assign ddout = dout[FF_NUM];
endmodule