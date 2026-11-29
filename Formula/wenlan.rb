class Wenlan < Formula
  desc "Wenlan CLI and daemon: docs, skills and rules your AI tools keep current"
  homepage "https://github.com/wenlan-app/wenlan"
  version "0.22.10"
  url "https://github.com/wenlan-app/wenlan/releases/download/v0.22.10/wenlan-darwin-arm64.tar.gz"
  sha256 "61453cd7305d8904f651f1322dfa31c9d1eb0a1b6be7c13f3d75f16d5bad50ae"
  license "Apache-2.0"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  on_macos do
    depends_on arch: :arm64
  end

  def install
    bin.install "wenlan", "wenlan-server"
  end

  test do
    assert_match "wenlan", shell_output("#{bin}/wenlan --help")
    assert_match "wenlan-server", shell_output("#{bin}/wenlan-server --help")
  end
end
