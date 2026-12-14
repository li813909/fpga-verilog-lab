# Learning notes

Short notes recorded while building each module.

## reg vs wire

A signal assigned inside an `always` or `initial` block must be declared
`reg` (combinational outputs in `always @(*)`, sequential logic in
`always @(posedge clk)`, testbench stimulus in `initial`/`always`).
Everything else is a `wire`.

## Why debounce needs a synchronizer first

A mechanical button is asynchronous to the FPGA clock. Sampling it
directly can drive a flip-flop metastable. Two flops in series give the
first one a full clock period to resolve before the value is used; only
then does the stability counter make sense.

## UART baud divider error

`BAUD_DIV = CLK_FREQ / BAUD` truncates. At 50 MHz / 115200 the ideal
divider is 434.03, so using 434 gives about 0.006% error — far inside
the roughly 2% budget a UART receiver tolerates over one 10-bit frame.

## Overlapping sequence detection

After matching `1101`, the trailing `1` can be the start of the next
match, so the FSM goes back to the "matched 1" state (or "matched 11"
if the next bit is also 1) instead of restarting from zero.
