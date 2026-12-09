class WenlanMcp < Formula
  desc "MCP server for Wenlan: docs, skills and rules your AI tools keep current"
  homepage "https://github.com/wenlan-app/wenlan"
  version "0.23.1"
  url "https://github.com/wenlan-app/wenlan/releases/download/v0.23.1/wenlan-mcp-darwin-arm64.tar.gz"
  sha256 "ac74db9ec5d06ba4ed51d2e850cd02dc922224d03335a4005d553dd876d76883"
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
