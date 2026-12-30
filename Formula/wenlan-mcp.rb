class WenlanMcp < Formula
  desc "MCP server for Wenlan: tell one agent, and the others know it"
  homepage "https://github.com/wenlan-app/wenlan"
  version "0.24.8"
  url "https://github.com/wenlan-app/wenlan/releases/download/v0.24.8/wenlan-mcp-darwin-arm64.tar.gz"
  sha256 "71256484adc4cf975671489c3d34016cce96c1c388f543d9b8c818fa293cd83d"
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
