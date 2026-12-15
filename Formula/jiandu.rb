class Jiandu < Formula
  desc "Filesystem memory and MCP server for AI agents"
  homepage "https://github.com/bigduu/Jiandu"

  if Homebrew::SimulateSystem.simulating_or_running_on_macos?
    url "https://github.com/bigduu/Jiandu/releases/download/v0.7.0/jiandu-v0.7.0-universal-apple-darwin.tar.gz"
    sha256 "2c4919addb7e9f2634d8dac3c581cbe47bfb890d6270a3937c7b8a8f249b9a1e"
  else
    url "https://github.com/bigduu/Jiandu/archive/refs/tags/v0.7.0.tar.gz"
    sha256 "a169fae38b015a4ed58ecdd50a377b23caaae1c8ea2695d483fb7e4ae9f0f5c4"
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
