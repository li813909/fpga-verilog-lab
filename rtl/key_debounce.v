// key_debounce.v
// Push-button debouncer with two-flop synchronizer.
// key_in is active low. key_out is the cleaned level (1 = pressed),
// key_pressed pulses for one clock on a confirmed press.
`timescale 1ns / 1ps

module key_debounce #(
    parameter CLK_FREQ    = 50_000_000,
    parameter DEBOUNCE_MS = 20
) (
    input  wire clk,
    input  wire rst_n,
    input  wire key_in,
    output reg  key_out,
    output reg  key_pressed
);
    localparam integer CNT_MAX = CLK_FREQ / 1000 * DEBOUNCE_MS;

    reg sync1, sync2;
    reg [$clog2(CNT_MAX)-1:0] cnt;
    wire pressed_level = ~sync2;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            sync1 <= 1'b1;
            sync2 <= 1'b1;
        end else begin
            sync1 <= key_in;
            sync2 <= sync1;
        end
    end

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            cnt         <= 0;
            key_out     <= 1'b0;
            key_pressed <= 1'b0;
        end else begin
            key_pressed <= 1'b0;
            if (pressed_level == key_out) begin
                cnt <= 0;
            end else if (cnt == CNT_MAX - 1) begin
                cnt     <= 0;
                key_out <= pressed_level;
                if (pressed_level)
                    key_pressed <= 1'b1;
            end else begin
                cnt <= cnt + 1'b1;
            end
        end
    end
endmodule
