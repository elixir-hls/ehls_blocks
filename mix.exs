defmodule EHLSBlocks.MixProject do
  use Mix.Project

  def project do
    [
      app: :ehls_blocks,
      version: "0.2.0",
      elixir: "~> 1.18",
      elixirc_paths: ["lib"],
      # lcd.erl
      erlc_paths: ["lib"],
      erlc_options: if(Mix.env() == :test, do: [:debug_info, {:d, :TEST}], else: [:debug_info]),
      deps: deps(),
      description: "Elixir HLS blocks for I2S audio output and ILI9486 displays with XPT2046 touch",
      package: [
        licenses: ["Apache-2.0"],
        links: %{"GitHub" => "https://github.com/elixir-hls/ehls_blocks"},
        files: ~w(docs examples csr_headers.json gateware lib src mix.exs README.md CHANGELOG.md LICENSE),
        exclude_patterns: [~r/__pycache__/, ~r/\.pyc$/]
      ]
    ]
  end

  def application, do: []

  defp deps do
    [
      # ELIXIR_HLS: a working copy
      if(path = System.get_env("ELIXIR_HLS"), do: {:elixir_hls, path: path}, else: {:elixir_hls, "~> 0.4"})
    ]
  end
end
