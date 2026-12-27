`timescale 1ns/1ps

module TB_NFF_Synchronizer(
);
    reg clk;
    reg rst_n;
    reg i_signal;
    wire o_signal;

    //Clock
    initial clk = 1'b0;
    always begin
        #5 clk = ~clk;
    end

   // DUT
    NFF_Synchronizer #(.FF_NUM(6)) Synchronizer_DUT (
        .clk  (clk),
        .rst_n(rst_n),
        .din  (i_signal),
        .ddout (o_signal)
    );

    // Test Logic
    initial begin
        rst_n    = 1'b0;
        i_signal = 1'b0;
        #20 rst_n    = 1'b1;
        #12 i_signal = 1'b1;   // t = 32 ns, clock kenarına hizalı değil
        #12 i_signal = 1'b0;
        #12 i_signal = 1'b1;
        #12 i_signal = 1'b0;
        #12 i_signal = 1'b1;
        #50 i_signal = 1'b0;   // t = 82 ns
        #50 $finish;
    end

endmodule