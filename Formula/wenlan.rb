class Wenlan < Formula
  desc "Wenlan CLI and daemon: tell one agent, and the others know it"
  homepage "https://github.com/wenlan-app/wenlan"
  version "0.24.8"
  url "https://github.com/wenlan-app/wenlan/releases/download/v0.24.8/wenlan-darwin-arm64.tar.gz"
  sha256 "0481f727ce1ae9bcc5a45ce3cea2b4cc674022a281baae239677e3a56300afff"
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
