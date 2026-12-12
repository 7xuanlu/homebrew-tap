class WenlanMcp < Formula
  desc "MCP server for Wenlan: docs, skills and rules your AI tools keep current"
  homepage "https://github.com/wenlan-app/wenlan"
  version "0.23.3"
  url "https://github.com/wenlan-app/wenlan/releases/download/v0.23.3/wenlan-mcp-darwin-arm64.tar.gz"
  sha256 "57f56bc3b31d1137166fcba0dae0c390f3d2582d79861b7d2af58b8c95b42255"
  license "Apache-2.0"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  on_macos do
    depends_on arch: :arm64
  end

  def install
    bin.install "wenlan-mcp"
  end

  test do
    assert_match "wenlan-mcp", shell_output("#{bin}/wenlan-mcp --help")
  end
end
