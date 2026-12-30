# Changelog

## 0.2.0 (unreleased)

Needs elixir_hls 0.4.

- `ehls_blocks` combines `atomvm_tang25k_i2s` and `atomvm_tang25k_rpi_display_35inch`.
  Keep `EHLS.I2S` and replace `EHLS.RPiDisplay35` with `EHLS.ILI9486`.
- The I2S example uses a typed function and returns a list from each transform step.
- A drawing engine in the FPGA owns the display: it sets the panel up after reset and runs the drawing of the CPU and of circuits, a
  transaction at a time. `:lcd.fill/5` and `:lcd.text/6` return once their drawing is on its way; `:lcd.wait/0` waits for its end (elixir-hls/atomvm-tang25k-rpi-display-3.5inch#2).
- Circuits draw: the sinks `lcd_ops()` and `lcd_pixels(x, y, w, h)` in a `definstance`.
- New: `:lcd.ops/1`, any drawing commands, and `:lcd.clock/1`, the display's clock.
- `:lcd` runs on Nerves too, in Erlang; on AtomVM its NIFs take the functions' place. The display's clock follows the SoC's.
- DC and CS keep their levels for 400 ns after a word before they change, which the display's shift registers need.

## 0.1.0 (2026-11-20)

As `atomvm_tang25k_rpi_display_35inch`: `:lcd`, the display and its touch panel from the CPU.

As `atomvm_tang25k_i2s`: `i2s_out()`, a pipeline's sink for I2S amplifiers.
