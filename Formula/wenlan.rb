class Wenlan < Formula
  desc "Wenlan CLI and daemon: tell one agent, and the others know it"
  homepage "https://github.com/wenlan-app/wenlan"
  version "0.24.6"
  url "https://github.com/wenlan-app/wenlan/releases/download/v0.24.6/wenlan-darwin-arm64.tar.gz"
  sha256 "5e2008bf6a6520759ac41e458bf9e2645798f0a5bc1ec390d493d7e1b4dfe51d"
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
