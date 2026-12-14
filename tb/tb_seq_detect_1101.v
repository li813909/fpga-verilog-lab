`timescale 1ns / 1ps
module tb_seq_detect_1101;
    reg clk = 0, rst_n = 0, din = 0;
    wire detect;
    always #10 clk = ~clk;
    reg [15:0] pattern = 16'b1101_1011_0100_1101;
    integer i;

    seq_detect_1101 dut (.clk(clk), .rst_n(rst_n), .din(din), .detect(detect));

    initial begin
        #100 rst_n = 1;
        for (i = 15; i >= 0; i = i - 1) begin
            @(negedge clk); din = pattern[i];
        end
        #200 $finish;
    end
endmodule
