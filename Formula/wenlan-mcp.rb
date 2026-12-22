class WenlanMcp < Formula
  desc "MCP server for Wenlan: docs, skills and rules your AI tools keep current"
  homepage "https://github.com/wenlan-app/wenlan"
  version "0.24.0"
  url "https://github.com/wenlan-app/wenlan/releases/download/v0.24.0/wenlan-mcp-darwin-arm64.tar.gz"
  sha256 "59acdf9fd49df5f04137c1e4eaec7eb16ea830c2541be7e15bae19fd57cb076c"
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
