# ehls_blocks

Use one Hex dependency for I2S audio and ILI9486 displays on Elixir HLS 0.4.
Add it alongside the board package in `mix.exs`.

```elixir
{:ehls_blocks, "~> 0.2.0"}
```

Select the hardware in the module that uses it. For audio alone, use
`use EHLS, blocks: [EHLS.I2S]`. For a display driven by the CPU, use
`use EHLS, blocks: [EHLS.ILI9486], peripherals: [:lcd]`. For both, use

```elixir
use EHLS, blocks: [EHLS.I2S, EHLS.ILI9486], peripherals: [:lcd]
```

| Module | Interface | Example |
|---|---|---|
| [EHLS.I2S](docs/i2s.md) | `i2s_out()` sends stereo frames to an amplifier or DAC | [Tone generator](examples/lib/tone_demo.ex) |
| [EHLS.ILI9486](docs/ili9486.md) | `lcd_ops()`, `lcd_pixels(x, y, w, h)` and the `:lcd` drawing and touch API | [Colour bars](examples/lib/lcd_bars.ex) |

When migrating, replace either or both of `atomvm_tang25k_i2s` and
`atomvm_tang25k_rpi_display_35inch` with the single dependency above.
Keep `EHLS.I2S` and change `EHLS.RPiDisplay35` to `EHLS.ILI9486`.
If you list block dependencies explicitly in `config :elixir_hls, blocks:`,
include `:ehls_blocks` once. USB host and RTL-SDR remain separate dependencies.

## License

[Apache-2.0](LICENSE). The Terminus font in `src/font.h` uses the SIL Open Font License 1.1.
