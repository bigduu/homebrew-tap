class Jiandu < Formula
  desc "Filesystem memory and MCP server for AI agents"
  homepage "https://github.com/bigduu/Jiandu"

  if Homebrew::SimulateSystem.simulating_or_running_on_macos?
    url "https://github.com/bigduu/Jiandu/releases/download/v0.6.0/jiandu-v0.6.0-universal-apple-darwin.tar.gz"
    sha256 "79ede0c59fc8ee0df494ef0c0e8c70c4453ded5f36a037c380a49bcdfd551e6f"
  else
    url "https://github.com/bigduu/Jiandu/archive/refs/tags/v0.6.0.tar.gz"
    sha256 "e873d02367fbb40cf2c591a35505eab81a64016e0303150180c4a27f647c6d48"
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
