`timescale 1ns / 1ps

module TB_Half_Cycle_Synchronizer;

    reg clk;
    reg rst_n;
    reg i_signal;
    wire o_signal;

    FF_Synchronizer uut (
        .clk(clk),
        .rst_n(rst_n),
        .i_signal(i_signal),
        .o_signal(o_signal)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 100MHz clock
    end

    initial begin
        rst_n = 0;
        i_signal = 0;
        #20 rst_n = 1; // Release reset after 20ns

        // Test case 1: Input signal goes high
        #10 i_signal = 1;
        #10 i_signal = 0;

        // Test case 2: Input signal goes low
        #10 i_signal = 1;
        #10 i_signal = 0;

        // Test case 3: Input signal toggles rapidly
        #3 i_signal = 1;
        #3 i_signal = 0;
        #3 i_signal = 1;
        #3 i_signal = 0;
        #3 i_signal = 1;
        #3 i_signal = 0;
        #3 i_signal = 1;
        #3 i_signal = 0;
        
        // Finish simulation after some time
        #50 $finish;
    end

endmodule