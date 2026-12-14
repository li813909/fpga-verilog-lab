`timescale 1ns / 1ps
module tb_sync_fifo;
    reg clk = 0, rst_n = 0, wr_en = 0, rd_en = 0;
    reg [7:0] din = 0;
    wire [7:0] dout;
    wire full, empty;
    wire [4:0] count;
    always #10 clk = ~clk;
    integer i;

    sync_fifo #(.WIDTH(8), .DEPTH(16)) dut (
        .clk(clk), .rst_n(rst_n), .wr_en(wr_en), .din(din),
        .rd_en(rd_en), .dout(dout), .full(full), .empty(empty), .count(count));

    initial begin
        #100 rst_n = 1;
        for (i = 0; i < 16; i = i + 1) begin
            @(posedge clk); wr_en <= 1; din <= i[7:0];
        end
        @(posedge clk); wr_en <= 0;
        for (i = 0; i < 16; i = i + 1) begin
            @(posedge clk); rd_en <= 1;
        end
        @(posedge clk); rd_en <= 0;
        #200 $finish;
    end
endmodule
