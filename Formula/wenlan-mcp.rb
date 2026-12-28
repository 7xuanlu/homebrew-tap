class WenlanMcp < Formula
  desc "MCP server for Wenlan: tell one agent, and the others know it"
  homepage "https://github.com/wenlan-app/wenlan"
  version "0.24.6"
  url "https://github.com/wenlan-app/wenlan/releases/download/v0.24.6/wenlan-mcp-darwin-arm64.tar.gz"
  sha256 "bb6d9733b0881875da3064037c011373555a56d55e2ce761730e2ff521930dce"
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
