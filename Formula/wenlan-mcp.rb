class WenlanMcp < Formula
  desc "MCP server for Wenlan: docs, skills and rules your AI tools keep current"
  homepage "https://github.com/wenlan-app/wenlan"
  version "0.23.0"
  url "https://github.com/wenlan-app/wenlan/releases/download/v0.23.0/wenlan-mcp-darwin-arm64.tar.gz"
  sha256 "d6fc6bbeaf894cce4a3eca3f967633c96e683b13a01a64259fefd37c704cf757"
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
