class Nova < Formula
  desc "Computer Use MCP server for macOS desktop control"
  homepage "https://github.com/bigduu/Nova"
  url "https://github.com/bigduu/Nova/releases/download/v0.3.5/nova-v0.3.5-universal-apple-darwin.tar.gz"
  sha256 "f0c7250e76141388f6b5f0b0636add770e77cee89a6363b360015aadf69b506d"
  license "MIT"

  depends_on :macos

  def install
    bin.install "nova"
  end

  test do
    system bin/"nova", "--version"
  end
end
