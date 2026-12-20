class Nova < Formula
  desc "Computer Use MCP server for macOS desktop control"
  homepage "https://github.com/bigduu/Nova"
  url "https://github.com/bigduu/Nova/releases/download/v0.3.6/nova-v0.3.6-universal-apple-darwin.tar.gz"
  sha256 "272a9fe566e412d97e96f307617e3f7b4a8a71908f9d58ca49fd75fb3fc75cda"
  license "MIT"

  depends_on :macos

  def install
    bin.install "nova"
  end

  test do
    system bin/"nova", "--version"
  end
end
