class Nova < Formula
  desc "Computer Use MCP server for macOS desktop control"
  homepage "https://github.com/bigduu/Nova"
  url "https://github.com/bigduu/Nova/releases/download/v0.3.2/nova-v0.3.2-universal-apple-darwin.tar.gz"
  sha256 "179cd20bc0f664fee86aebcd9836f4d00c595f7bc09b13495d540bd5ef2c2e1f"
  license "MIT"

  depends_on :macos

  def install
    bin.install "nova"
  end

  test do
    system bin/"nova", "--version"
  end
end
