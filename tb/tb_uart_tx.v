`timescale 1ns / 1ps
module tb_uart_tx;
    reg clk = 0, rst_n = 0, tx_start = 0;
    reg [7:0] tx_data = 8'hA5;
    wire tx, tx_busy, tx_done;
    always #10 clk = ~clk;  // 50 MHz

    uart_tx #(.CLK_FREQ(50_000_000), .BAUD(115200)) dut (
        .clk(clk), .rst_n(rst_n), .tx_start(tx_start),
        .tx_data(tx_data), .tx(tx), .tx_busy(tx_busy), .tx_done(tx_done));

    initial begin
        #100 rst_n = 1;
        #100 tx_start = 1;
        #20  tx_start = 0;
        wait (tx_done);
        #1000 $finish;
    end
endmodule
