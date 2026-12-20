class Jiandu < Formula
  desc "Filesystem memory and MCP server for AI agents"
  homepage "https://github.com/bigduu/Jiandu"

  if Homebrew::SimulateSystem.simulating_or_running_on_macos?
    url "https://github.com/bigduu/Jiandu/releases/download/v0.10.2/jiandu-v0.10.2-universal-apple-darwin.tar.gz"
    sha256 "c3fc88e0f7be0cecf00df4926217cbd418fe90c17056e9361d19fe9b86899235"
  else
    url "https://github.com/bigduu/Jiandu/archive/refs/tags/v0.10.2.tar.gz"
    sha256 "5f621e9dc2bf1cd4c718ec9d90e5dcb2655906a270d9c7398e803d7a48e66afe"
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
