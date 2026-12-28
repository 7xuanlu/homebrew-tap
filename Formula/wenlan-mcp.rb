class WenlanMcp < Formula
  desc "MCP server for Wenlan: tell one agent, and the others know it"
  homepage "https://github.com/wenlan-app/wenlan"
  version "0.24.7"
  url "https://github.com/wenlan-app/wenlan/releases/download/v0.24.7/wenlan-mcp-darwin-arm64.tar.gz"
  sha256 "86f41544677b12da6566d029f813843008b51b30af397031034bf55af1fc64e1"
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
