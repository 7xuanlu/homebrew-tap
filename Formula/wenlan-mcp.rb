class WenlanMcp < Formula
  desc "MCP server for Wenlan: docs, skills and rules your AI tools keep current"
  homepage "https://github.com/wenlan-app/wenlan"
  version "0.23.5"
  url "https://github.com/wenlan-app/wenlan/releases/download/v0.23.5/wenlan-mcp-darwin-arm64.tar.gz"
  sha256 "4acb1ddcdbc3caf40b57a53f490130bcbb332095342ab75167e8f8983f0ba177"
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
