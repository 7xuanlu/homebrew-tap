class WenlanMcp < Formula
  desc "MCP server for Wenlan: docs, skills and rules your AI tools keep current"
  homepage "https://github.com/wenlan-app/wenlan"
  version "0.24.4"
  url "https://github.com/wenlan-app/wenlan/releases/download/v0.24.4/wenlan-mcp-darwin-arm64.tar.gz"
  sha256 "b151539780bc86ac9a3b20b57129acc2c32c66466e1841d93a17e4889597dbfb"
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
