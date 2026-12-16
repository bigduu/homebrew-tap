class Jiandu < Formula
  desc "Filesystem memory and MCP server for AI agents"
  homepage "https://github.com/bigduu/Jiandu"

  if Homebrew::SimulateSystem.simulating_or_running_on_macos?
    url "https://github.com/bigduu/Jiandu/releases/download/v0.9.0/jiandu-v0.9.0-universal-apple-darwin.tar.gz"
    sha256 "4ffc22c1ac1a6d8fbb5a55eca1b4338da883acba2fce6740115207a988f7a4fa"
  else
    url "https://github.com/bigduu/Jiandu/archive/refs/tags/v0.9.0.tar.gz"
    sha256 "dc47ed32258a261309601c247026dbe96011f1a794021361ea730ed2c80e65af"
  end
  license "MIT"

  on_linux do
    depends_on "rust" => :build
  end

  def install
    if OS.mac?
      bin.install "jiandu"
    else
      system "cargo", "install", *std_cargo_args(path: "crates/jiandu-mcp")
    end
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/jiandu --help")
  end
end
