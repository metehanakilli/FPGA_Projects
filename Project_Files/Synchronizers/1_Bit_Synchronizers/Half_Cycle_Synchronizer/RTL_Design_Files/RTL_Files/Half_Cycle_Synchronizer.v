/////////////////////////////////////////////////////////////////////////////////
// Company: //
// Engineer: Metehan Akilli & Mustafa Berkay Akcan
//
// Create Date: 27.12.2026 22:45:16
// Design Name:  
// Module Name: 
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
/////////////////////////////////////////////////////////////////////////////////


module FF_Synchronizer (
    input  wire clk,                                 //System Clock
    input  wire rst_n,                               //Active Low Reset
    input  wire i_signal,                            //Input Signal of FF1
    output reg o_signal                              //Output Signal of FF2
    ); 

    reg metastable_signal;                           //Metastable Signal of FF1

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            metastable_signal <= 1'b0;               //Reset FF1
            o_signal          <= 1'b0;               //Reset FF2
        end else begin
                o_signal <= metastable_signal;       //Update FF2
            end
        end

    always @(negedge clk or negedge rst_n) begin
        if (!rst_n) begin
            metastable_signal <= 1'b0;               //Reset FF1
            o_signal <= 1'b0;                        //Reset FF2
        end else begin
                metastable_signal <= i_signal;       //Update FF1
            end
        end
endmodule