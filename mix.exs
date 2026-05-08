defmodule Kaffy.MixProject do
  use Mix.Project

  @source_url "https://github.com/aesmail/kaffy"
  @version "0.11.0"

  def project do
    [
      app: :kaffy,
      version: @version,
      elixir: "~> 1.12",
      compilers: Mix.compilers(),
      elixirc_paths: elixirc_paths(Mix.env()),
      start_permanent: Mix.env() == :prod,
      description: description(),
      package: package(),
      name: "Kaffy",
      deps: deps(),
      docs: docs()
    ]
  end

  # Run "mix help compile.app" to learn about applications.
  def application do
    [
      mod: {Kaffy.Application, []},
      extra_applications: [:logger]
    ]
  end

  # Specifies which paths to compile per environment.
  defp elixirc_paths(:test), do: ["lib", "test/fixtures"]
  defp elixirc_paths(_), do: ["lib"]

  # Run "mix help deps" to learn about dependencies.
  defp deps do
    [
      {:phoenix, "~> 1.7.21 or ~> 1.8.0"},
      {:phoenix_html, "~> 4.0"},
      {:phoenix_html_helpers, "~> 1.0"},
      {:phoenix_view, "~> 2.0.2"},
      {:mock, "~> 0.3.3", only: :test},
      {:ecto, "~> 3.0"},
      {:ex_doc, ">= 0.0.0", only: :dev, runtime: false},
      {:jason, "~> 1.3", only: :test},
      {:decimal, "~> 2.2", optional: true}
    ]
  end

  defp description() do
    "Powerfully simple admin package for phoenix applications"
  end

  defp package() do
    [
      files: [
        "lib",
        "priv/static/assets/css/kaffy.css",
        "priv/static/assets/fonts/Ubuntu",
        "priv/static/assets/images/dashboard/circle.svg",
        "priv/static/assets/images/favicon/favicon-32x32.png",
        "priv/static/assets/images/logo.png",
        "priv/static/assets/images/logo-mini.png",
        "priv/static/assets/js/dashboard.js",
        "priv/static/assets/js/hoverable-collapse.js",
        "priv/static/assets/js/misc.js",
        "priv/static/assets/js/off-canvas.js",
        "priv/static/assets/js/phoenix_html.js",
        "priv/static/assets/js/select-all-checkbox.js",
        "priv/static/assets/scss/style.css",
        "priv/static/assets/vendors/chart.js/Chart.min.js",
        "priv/static/assets/vendors/css/vendor.bundle.base.css",
        "priv/static/assets/vendors/flatpickr/flatpickr.min.css",
        "priv/static/assets/vendors/flatpickr/flatpickr.min.js",
        "priv/static/assets/vendors/fontawesome/css/all.css",
        "priv/static/assets/vendors/fontawesome/webfonts",
        "priv/static/assets/vendors/js/ckeditor.js",
        "priv/static/assets/vendors/js/vendor.bundle.base.js",
        "mix.exs",
        "README*",
        "LICENSE*",
        "CHANGELOG*"
      ],
      maintainers: ["Abdullah Esmail"],
      licenses: ["MIT"],
      links: %{
        "GitHub" => @source_url,
        "Demo" => "https://kaffy.fly.dev/admin/",
        "Sponsor" => "https://github.com/sponsors/aesmail"
      }
    ]
  end

  def docs() do
    [
      extras: [
        "CHANGELOG.md": [],
        "LICENSE.md": [title: "License"],
        "README.md": [title: "Overview"]
      ],
      main: "readme",
      assets: "assets",
      source_url: @source_url,
      source_ref: "v#{@version}",
      canonical: "http://hexdocs.pm/kaffy",
      formatters: ["html"]
    ]
  end
end
