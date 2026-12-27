`timescale 1ns/1ps


module TB_Toggle_Synchronizer (
);
    reg clk_src;
    reg clk_dst;
    reg rst_src_n;
    reg rst_dst_n;
    reg i_pulse;
    wire o_pulse;

    initial begin
        clk_src = 1'b0;
        clk_dst = 1'b0;
        rst_src_n = 1'b0;
        rst_dst_n = 1'b0;
        i_pulse = 1'b0;
    end

    always begin
    #5; clk_src = ~clk_src;
    end

    always begin
    #8; clk_dst = ~clk_dst;
    end

    
    //DUT
    Toggle_Synchronizer DUT (
       .clk_src     (clk_src),                                  // System Clock
       .clk_dst     (clk_dst),                                  // Destination Clock
       .rst_src_n   (rst_src_n),                                // System Synchronous Reset
       .rst_dst_n   (rst_dst_n),                                // Destination Synchronous Reset
       .i_pulse     (i_pulse),                                  // Input pulse of System
       .o_pulse     (o_pulse)                                   // Synchronized Output Pulse
);

    initial begin
        #10; rst_dst_n = 1'b1; rst_src_n = 1'b1;
        #10; i_pulse = 1'b1;
        #7; i_pulse = 1'b0;
        #34; i_pulse = 1'b1;
        #7; i_pulse = 1'b0;
        #10; i_pulse = 1'b1;
        #7; i_pulse = 1'b0;
        #34; i_pulse = 1'b1;
        #7; i_pulse = 1'b0;
        #10; i_pulse = 1'b1;
        #7; i_pulse = 1'b0;
        #34; i_pulse = 1'b1;
        #7; i_pulse = 1'b0;
        #10; i_pulse = 1'b1;
        #7; i_pulse = 1'b0;
        #34; i_pulse = 1'b1;
        #7; i_pulse = 1'b0;
    end



endmodule
