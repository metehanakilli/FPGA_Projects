/////////////////////////////////////////////////////////////////////////////////
// Company: //
// Engineer: Metehan Akilli & Mustafa Berkay Akcan
//
// Create Date: 27.12.2026 22:45:16
// Design Name: Flip-Flop Unit
// Module Name: FF_Unit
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



module FF_Unit(
    input wire clk,
    input wire rst_n,
    input wire din,
    output reg dout
);

always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        dout <= 1'b0;   //Reset Output
    end else begin
        dout <= din;    //Update Output
    end
end

endmodule 