`timescale 1ps/1ps  

module TB_Edge_Detected_Synchronizer(
);
    reg clk;
    reg rst_n;
    reg i_signal;
    wire o_pulse;

    //Clock
    initial clk = 1'b0;
    always begin
        #5 clk = ~clk;
    end

   // DUT
    Edge_Detected_Synchronizer Synchronizer_DUT (
        .clk  (clk),
        .rst_n(rst_n),
        .i_signal (i_signal),
        .o_pulse (o_pulse)
    );

    // Test Logic
    initial begin
        rst_n    = 1'b0;
        i_signal = 1'b0;
        #20 rst_n    = 1'b1;
        #12 i_signal = 1'b1;   
        #12 i_signal = 1'b0;
        #12 i_signal = 1'b1;
        #12 i_signal = 1'b0;
        #12 i_signal = 1'b1;
        #50 i_signal = 1'b0;   
        #50 $finish;
    end
endmodule