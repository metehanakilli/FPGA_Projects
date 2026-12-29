`timescale 1ns/1ps

module TB_Feedback_Pulse_Synchronizer;

    reg  clk_src;
    reg  clk_dst;
    reg  rst_src_n;
    reg  rst_dst_n;
    reg  i_pulse;
    wire o_busy;
    wire o_pulse;

    initial begin
        clk_src = 1'b0;
        forever #5 clk_src = ~clk_src;
    end

    initial begin
        clk_dst = 1'b0;
        forever #13 clk_dst = ~clk_dst;
    end

    Feedback_Pulse_Synchronizer DUT (
        .clk_src   (clk_src),
        .clk_dst   (clk_dst),
        .rst_src_n (rst_src_n),
        .rst_dst_n (rst_dst_n),
        .i_pulse   (i_pulse),
        .o_busy    (o_busy),
        .o_pulse   (o_pulse)
    );

    initial begin
        rst_src_n = 1'b0;
        rst_dst_n = 1'b0;
        i_pulse   = 1'b0;

        #30;
        rst_src_n = 1'b1;
        rst_dst_n = 1'b1;

        #20;
        i_pulse = 1'b1;
        #10;
        i_pulse = 1'b0;

        #200;
        i_pulse = 1'b1;
        #10;
        i_pulse = 1'b0;

        #500;
        $finish;
    end

endmodule