defmodule SaunaCost.MixProject do
  use Mix.Project

  @version "1.0.0"
  @source_url "https://github.com/scrapertweeter3-prog/sauna-cost-ex"

  def project do
    [
      app: :sauna_cost,
      version: @version,
      elixir: "~> 1.14",
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      package: package(),
      description: description()
    ]
  end

  def application do
    [extra_applications: [:logger]]
  end

  defp deps do
    [{:ex_doc, ">= 0.0.0", only: :dev, runtime: false}]
  end

  defp description do
    "Sauna running-cost math in plain Elixir: cost per session from a " <>
      "heater power draw, session length and your electricity rate; " <>
      "break-even sessions against a gym sauna day-pass price; and " <>
      "simple sensitivity on rate and session length."
  end

  defp package do
    [
      name: :sauna_cost,
      files: ["lib", "mix.exs", "README*", "LICENSE*"],
      licenses: ["MIT"],
      links: %{
        "Website" => "https://hackedself.com",
        "GitHub" => @source_url
      }
    ]
  end
end
