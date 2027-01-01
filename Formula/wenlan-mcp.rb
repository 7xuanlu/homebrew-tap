class WenlanMcp < Formula
  desc "MCP server for Wenlan: tell one agent, and the others know it"
  homepage "https://github.com/wenlan-app/wenlan"
  version "0.24.10"
  url "https://github.com/wenlan-app/wenlan/releases/download/v0.24.10/wenlan-mcp-darwin-arm64.tar.gz"
  sha256 "0ae2a9ef50cf5e12b88fda6fc9fff72a8cbb938ac504c43cb2be8bf798bb4224"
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
