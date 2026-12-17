class Nova < Formula
  desc "Computer Use MCP server for macOS desktop control"
  homepage "https://github.com/bigduu/Nova"
  url "https://github.com/bigduu/Nova/releases/download/v0.3.4/nova-v0.3.4-universal-apple-darwin.tar.gz"
  sha256 "0224cd224e52e1612489a57e0d064e6f328d908314fcf65da7df635dbbfaf38f"
  license "MIT"

  depends_on :macos

  def install
    bin.install "nova"
  end

  test do
    system bin/"nova", "--version"
  end
end
