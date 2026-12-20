class Nova < Formula
  desc "Computer Use MCP server for macOS desktop control"
  homepage "https://github.com/bigduu/Nova"
  url "https://github.com/bigduu/Nova/releases/download/v0.3.7/nova-v0.3.7-universal-apple-darwin.tar.gz"
  sha256 "5af0533e92dd24080acc58cc2a9c181df291c047621c46d205e5433311e898d5"
  license "MIT"

  depends_on :macos

  def install
    bin.install "nova"
  end

  test do
    system bin/"nova", "--version"
  end
end
