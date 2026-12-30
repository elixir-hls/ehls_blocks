#!/usr/bin/env bash
# Run against a checkout of Elixir HLS with its dependencies installed.
set -euo pipefail
blocks=$(cd "$(dirname "$0")/.." && pwd)
cd "${ELIXIR_HLS:?Set ELIXIR_HLS to the elixir-hls checkout}"
out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT
export EHLS_SOC=litex EHLS_BLOCKS="$blocks"
for mode in audio display both; do
  case "$mode" in
    audio) src="$blocks/examples/lib/tone_demo.ex" ;;
    display) src="$out/display.ex"
      printf 'defmodule DisplayOnly do\n  use EHLS, blocks: [EHLS.ILI9486], peripherals: [:lcd]\nend\n' >"$src" ;;
    both) src="$out/both.ex"
      sed 's/blocks: \[EHLS.I2S\]/blocks: [EHLS.I2S, EHLS.ILI9486], peripherals: [:lcd]/' "$blocks/examples/lib/tone_demo.ex" >"$src" ;;
  esac
  mix ehls.compile --out "$out/$mode" --with "$blocks/lib/hls_i2s.ex" --with "$blocks/lib/hls_ili9486.ex" "$src"
  mkdir "$out/$mode/rtl"
  python3 priv/backend/litex/hls_soc.py "$out/$mode/hw" "$out/$mode/rtl" 50000000
  python3 - "$out/$mode" <<'PY'
import json, pathlib, sys
root = pathlib.Path(sys.argv[1])
expected = {"audio": {"hls_i2s"}, "display": {"hls_ili9486"}, "both": {"hls_i2s", "hls_ili9486"}}[root.name]
actual = {item["gateware"] for item in json.loads((root / "hw/packages.json").read_text())}
rtl = (root / "rtl/top.v").read_text()
assert actual == expected, (actual, expected)
assert ("audio_out" in rtl) == ("hls_i2s" in expected)
assert ("hls_ili9486" in rtl or "lcd_engine" in rtl) == ("hls_ili9486" in expected)
print(root.name, "OK")
PY
done
