module Edge_Detected_Synchronizer(
    input  wire clk,
    input  wire rst_n,
    input  wire i_signal,
    output wire o_pulse
);

    reg signal1;                                        //Output Signal of FF1
    reg signal2;                                        //Output Signal of FF2
    reg signal3;                                        //Output Signal of FF3

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            signal1 <= 1'b0;                            //Reset FF1
            signal2 <= 1'b0;                            //Reset FF2
            signal3 <= 1'b0;                            //Reset FF3
        end else begin
            signal1 <= i_signal;                        //Update FF1
            signal2 <= signal1;                         //Update FF2
            signal3 <= signal2;                         //Update FF3
        end
    end

    assign o_pulse = signal2 & ~signal3;                //Output Pulse

endmodule