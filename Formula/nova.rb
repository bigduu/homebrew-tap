class Nova < Formula
  desc "Computer Use MCP server for macOS desktop control"
  homepage "https://github.com/bigduu/Nova"
  url "https://github.com/bigduu/Nova/releases/download/v0.3.9/nova-v0.3.9-universal-apple-darwin.tar.gz"
  sha256 "b6dd949771948fa757a500082e22ec26f872b25a07c4fb60a6aa76ee5a63e8de"
  license "MIT"

  depends_on :macos

  def install
    bin.install "nova"
  end

  test do
    system bin/"nova", "--version"
  end
end
