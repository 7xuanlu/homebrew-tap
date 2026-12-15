class Wenlan < Formula
  desc "Wenlan CLI and daemon: docs, skills and rules your AI tools keep current"
  homepage "https://github.com/wenlan-app/wenlan"
  version "0.23.4"
  url "https://github.com/wenlan-app/wenlan/releases/download/v0.23.4/wenlan-darwin-arm64.tar.gz"
  sha256 "14a6f78a319d92e405d2862f8349ab6267625f657ca46955c8243d6104a4ef48"
  license "Apache-2.0"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  on_macos do
    depends_on arch: :arm64
  end

  def install
    bin.install "wenlan", "wenlan-tray"
    libexec.install "wenlan-server", "wenlan-mcp"
    bin.install_symlink libexec/"wenlan-server"
  end

  test do
    assert_match "wenlan", shell_output("#{bin}/wenlan --help")
    assert_match "wenlan-server", shell_output("#{bin}/wenlan-server --help")
    assert_match "wenlan-mcp", shell_output("#{libexec}/wenlan-mcp --help")
  end
end
