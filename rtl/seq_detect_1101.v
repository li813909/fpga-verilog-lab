// seq_detect_1101.v
// Overlapping "1101" sequence detector (Moore FSM).
// detect is high for one clock after the full pattern is received.
`timescale 1ns / 1ps

module seq_detect_1101 (
    input  wire clk,
    input  wire rst_n,
    input  wire din,
    output wire detect
);
    localparam S0 = 3'd0;  // nothing matched
    localparam S1 = 3'd1;  // 1
    localparam S2 = 3'd2;  // 11
    localparam S3 = 3'd3;  // 110
    localparam S4 = 3'd4;  // 1101

    reg [2:0] state, next_state;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            state <= S0;
        else
            state <= next_state;
    end

    always @(*) begin
        case (state)
            S0: next_state = din ? S1 : S0;
            S1: next_state = din ? S2 : S0;
            S2: next_state = din ? S2 : S3;
            S3: next_state = din ? S4 : S0;
            S4: next_state = din ? S2 : S0;  // overlap: trailing "1" restarts
            default: next_state = S0;
        endcase
    end

    assign detect = (state == S4);
endmodule
