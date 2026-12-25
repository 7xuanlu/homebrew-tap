class WenlanMcp < Formula
  desc "MCP server for Wenlan: docs, skills and rules your AI tools keep current"
  homepage "https://github.com/wenlan-app/wenlan"
  version "0.24.3"
  url "https://github.com/wenlan-app/wenlan/releases/download/v0.24.3/wenlan-mcp-darwin-arm64.tar.gz"
  sha256 "cc9b756cea180c84d9a8cf7331a20c118b92513ee9ae375fde9d8f01627ca8cf"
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
