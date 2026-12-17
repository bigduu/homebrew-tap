class Nova < Formula
  desc "Computer Use MCP server for macOS desktop control"
  homepage "https://github.com/bigduu/Nova"
  url "https://github.com/bigduu/Nova/releases/download/v0.3.3/nova-v0.3.3-universal-apple-darwin.tar.gz"
  sha256 "e4705d3f918472e57f917855bb28d93750929e16b66e1a7fcff572667a6bc99f"
  license "MIT"

  depends_on :macos

  def install
    bin.install "nova"
  end

  test do
    system bin/"nova", "--version"
  end
end
