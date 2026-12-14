# FPGA Verilog Lab

A small, growing collection of synthesizable Verilog modules and testbenches,
built while learning FPGA development from scratch on Xilinx hardware
(Vivado / Vitis flow, Zynq UltraScale+ board).

The goal is simple: every module is small enough to read in one sitting,
parameterized so it can be dropped into a real project, and accompanied by
notes on the idea behind it — not just the code.

## Modules

| Module | File | What it does |
| --- | --- | --- |
| `seg7_scan` | `rtl/seg7_scan.v` | Multiplexed 7-segment display scanner, packed BCD input, configurable digit count, refresh rate and active levels |
| `uart_tx` | `rtl/uart_tx.v` | UART transmitter, 8N1, parameterized clock frequency and baud rate |
| `key_debounce` | `rtl/key_debounce.v` | Push-button debouncer with two-flop synchronizer and one-clock press pulse |
| `seq_detect_1101` | `rtl/seq_detect_1101.v` | Overlapping "1101" sequence detector (Moore FSM) |
| `sync_fifo` | `rtl/sync_fifo.v` | Single-clock FIFO with full/empty flags and occupancy count |

## Testbenches

| Testbench | Covers |
| --- | --- |
| `tb/tb_uart_tx.v` | Sends one byte (0xA5) at 115200 baud from a 50 MHz clock |
| `tb/tb_sync_fifo.v` | Fills a 16-deep FIFO completely, then drains it |
| `tb/tb_seq_detect_1101.v` | Feeds a pattern containing overlapping matches |

Run them in Vivado xsim, or with any Verilog simulator, e.g. Icarus Verilog:

```bash
iverilog -o tb_uart_tx rtl/uart_tx.v tb/tb_uart_tx.v && vvp tb_uart_tx
```

## Conventions

- One module per file, file name matches module name.
- Active-low reset (`rst_n`) everywhere.
- Parameters use real-world units (`CLK_FREQ`, `BAUD`, `DEBOUNCE_MS`)
  instead of raw divider counts, so modules port between boards by
  changing parameters only.
- Sequential logic uses non-blocking assignment; combinational logic
  uses blocking assignment.

## Roadmap

- [ ] UART receiver (`uart_rx`) with mid-bit sampling
- [ ] SPI master
- [ ] I2C master
- [ ] PWM generator with duty-cycle input
- [ ] Fixed-point 3x3 convolution datapath
- [ ] AXI4-Lite register wrapper examples

## License

MIT — see [LICENSE](LICENSE).
