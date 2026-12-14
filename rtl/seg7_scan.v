// seg7_scan.v
// Multiplexed 7-segment display scanner.
// Input is packed BCD, one nibble per digit (digit 0 = least significant).
// Segment order: seg[6:0] = {g, f, e, d, c, b, a}.
`timescale 1ns / 1ps

module seg7_scan #(
    parameter DIGITS         = 4,
    parameter CLK_FREQ       = 50_000_000,
    parameter SCAN_HZ        = 1000,   // full-frame refresh rate
    parameter SEG_ACTIVE_LOW = 1,
    parameter SEL_ACTIVE_LOW = 1
) (
    input  wire                  clk,
    input  wire                  rst_n,
    input  wire [DIGITS*4-1:0]   bcd,
    output reg  [6:0]            seg,
    output reg  [DIGITS-1:0]     sel
);
    localparam integer DIV = CLK_FREQ / (SCAN_HZ * DIGITS);

    reg [$clog2(DIV)-1:0] div_cnt;
    reg [$clog2(DIGITS)-1:0] digit_idx;
    reg [3:0] cur_bcd;
    reg [6:0] seg_raw;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            div_cnt   <= 0;
            digit_idx <= 0;
        end else if (div_cnt == DIV - 1) begin
            div_cnt   <= 0;
            digit_idx <= (digit_idx == DIGITS - 1) ? 0 : digit_idx + 1'b1;
        end else begin
            div_cnt <= div_cnt + 1'b1;
        end
    end

    always @(*) begin
        cur_bcd = bcd[digit_idx*4 +: 4];
        case (cur_bcd)
            4'd0: seg_raw = 7'b0111111;
            4'd1: seg_raw = 7'b0000110;
            4'd2: seg_raw = 7'b1011011;
            4'd3: seg_raw = 7'b1001111;
            4'd4: seg_raw = 7'b1100110;
            4'd5: seg_raw = 7'b1101101;
            4'd6: seg_raw = 7'b1111101;
            4'd7: seg_raw = 7'b0000111;
            4'd8: seg_raw = 7'b1111111;
            4'd9: seg_raw = 7'b1101111;
            default: seg_raw = 7'b0000000;
        endcase
        seg = SEG_ACTIVE_LOW ? ~seg_raw : seg_raw;
        sel = SEL_ACTIVE_LOW ? ~(1'b1 << digit_idx) : (1'b1 << digit_idx);
    end
endmodule
