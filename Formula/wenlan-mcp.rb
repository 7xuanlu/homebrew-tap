class WenlanMcp < Formula
  desc "MCP server for Wenlan: docs, skills and rules your AI tools keep current"
  homepage "https://github.com/wenlan-app/wenlan"
  version "0.24.1"
  url "https://github.com/wenlan-app/wenlan/releases/download/v0.24.1/wenlan-mcp-darwin-arm64.tar.gz"
  sha256 "5511b45de09d511dafc98e7f787f95b10b44a561e809d7de29e759f7161c959c"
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
