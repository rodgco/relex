defmodule Relex.MixProject do
  use Mix.Project

  def project do
    [
      app: :relex,
      version: "2.0.0",
      elixir: "~> 1.16",
      description: "Relaxed release management for Elixir projects",
      package: package()
    ]
  end

  def application do
    [
      extra_applications: [:logger]
    ]
  end

  defp package do
    [
      maintainers: ["Rodrigo Couto <r@rodg.co>"],
      licenses: ["MIT"],
      links: %{"GitHub" => "https://github.com/rodgco/relex"},
      files: ~w(lib mix.exs README.md LICENSE CHANGELOG.md)
    ]
  end
end
