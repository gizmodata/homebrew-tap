# typed: false
# frozen_string_literal: true

# GizmoSQL edge — EXPERIMENTAL, built against the newest DuckDB
# major (DuckDB 2.0). Not for production workloads.
# Installs as gizmosql_server_edge / gizmosql_client_edge so it can
# coexist with the `gizmosql` and `gizmosql-lts` formulas.
class GizmosqlEdge < Formula
  desc "GizmoSQL (edge channel, experimental) — Flight SQL server on DuckDB 2.0"
  homepage "https://docs.gizmosql.com/edge_channel/"
  version "1.42.5"
  license "Apache-2.0"

  on_macos do
    depends_on macos: :sequoia
    if Hardware::CPU.arm?
      url "https://github.com/gizmodata/gizmosql/releases/download/v1.42.5/gizmosql_cli_macos_arm64_edge.zip"
      sha256 "c173bb8ff560f465a2b72b42f063a9479e83d3dcd143b93cea25e19428eedc8c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gizmodata/gizmosql/releases/download/v1.42.5/gizmosql_cli_linux_arm64_edge.zip"
      sha256 "e4aa66474a75743d80c2b41f7a6cd613743f79ab0694778cabf95dfe19d88a16"
    elsif Hardware::CPU.intel?
      url "https://github.com/gizmodata/gizmosql/releases/download/v1.42.5/gizmosql_cli_linux_amd64_edge.zip"
      sha256 "ba78f7f21ebf1e4acc514fbe717cf405bfe7edceb663fa5168207315759da0c2"
    end
  end

  def install
    bin.install "gizmosql_server_edge"
    bin.install "gizmosql_client_edge"
  end

  def caveats
    <<~EOS
      WARNING: the edge channel is EXPERIMENTAL and NOT meant for production
      workloads. It runs on the newest DuckDB major (2.0); behavior and
      extensions can change or break between releases, and database files it
      creates cannot be opened by the stable or LTS channels. See:
        https://docs.gizmosql.com/edge_channel/

      Edge channel binaries install as gizmosql_server_edge and gizmosql_client_edge.

      Start a GizmoSQL edge server:
        GIZMOSQL_PASSWORD=tiger gizmosql_server_edge --database-filename my_database.duckdb --username scott

      Connect with the interactive SQL shell:
        GIZMOSQL_PASSWORD=tiger gizmosql_client_edge --host localhost --username scott
    EOS
  end

  test do
    assert_match "gizmosql_server", shell_output("#{bin}/gizmosql_server_edge --help 2>&1", 1)
  end
end
