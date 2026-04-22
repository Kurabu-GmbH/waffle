defmodule Waffle.Mixfile do
  use Mix.Project

  @version "1.1.9"

  def project do
    [
      app: :waffle,
      version: @version,
      elixir: "~> 1.4",
      source_url: "https://github.com/elixir-waffle/waffle",
      deps: deps(),
      docs: docs(),

      # Hex
      description: description(),
      package: package()
    ]
  end

  defp description do
    """
    Flexible file upload and attachment library for Elixir.
    """
  end

  defp package do
    [
      maintainers: ["Boris Kuznetsov"],
      licenses: ["Apache 2.0"],
      links: %{"GitHub" => "https://github.com/elixir-waffle/waffle"},
      files: ~w(mix.exs README.md CHANGELOG.md lib)
    ]
  end

  defp docs do
    [
      main: "readme",
      source_ref: "v#{@version}",
      extras: [
        "README.md",
        "documentation/examples/local.md",
        "documentation/examples/s3.md",
        "documentation/livebooks/custom_transformation.livemd"
      ]
    ]
  end

  def application do
    [
      extra_applications: [
        :logger,
        # Used by Mix.generator.embed_template/2
        :eex
      ]
    ]
  end

  defp deps do
    [
      # ex_aws is required because waffle uses ExAws.Request.HttpClient for remote file
      # downloads. This decouples waffle from any specific hackney version — users can
      # plug in any compatible HTTP client via: config :ex_aws, http_client: MyApp.HttpClient
      {:ex_aws, "~> 2.1"},

      # Only needed when using the default ExAws.Request.Hackney HTTP client.
      # If you configure a different client (Req, Finch, etc.) this dep can be dropped.
      # Version is constrained to ~> 1.16 by ex_aws; once ex_aws supports hackney 3.x
      # this constraint can be updated without any changes to waffle's code.
      {:hackney, "~> 1.9"},

      # If using Amazon S3
      # ex_aws_s3 and sweet_xml remain optional — only needed for S3 storage
      {:ex_aws_s3, "~> 2.1", optional: true},
      {:sweet_xml, "~> 0.6", optional: true},

      # Test
      {:mock, "~> 0.3", only: :test},

      # Dev
      {:ex_doc, "~> 0.21", only: :dev},

      # Dev, Test
      {:credo, "~> 1.4", only: [:dev, :test], runtime: false}
    ]
  end
end
