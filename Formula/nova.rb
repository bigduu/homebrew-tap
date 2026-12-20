class Nova < Formula
  desc "Computer Use MCP server for macOS desktop control"
  homepage "https://github.com/bigduu/Nova"
  url "https://github.com/bigduu/Nova/releases/download/v0.3.8/nova-v0.3.8-universal-apple-darwin.tar.gz"
  sha256 "c8e7a82eb549da3d94a91244a52fa2cc75ef8cea9ff52acad19085f63b238af7"
  license "MIT"

  depends_on :macos

  def install
    bin.install "nova"
  end

  test do
    system bin/"nova", "--version"
  end
end
