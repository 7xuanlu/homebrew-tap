class WenlanMcp < Formula
  desc "MCP server for Wenlan: tell one agent, and the others know it"
  homepage "https://github.com/wenlan-app/wenlan"
  version "0.24.9"
  url "https://github.com/wenlan-app/wenlan/releases/download/v0.24.9/wenlan-mcp-darwin-arm64.tar.gz"
  sha256 "c4c56288480db08df1370d1ca0f63d4fdea2b166a66508fe164cb781eac0859a"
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
