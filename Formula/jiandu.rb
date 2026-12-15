class Jiandu < Formula
  desc "Filesystem memory and MCP server for AI agents"
  homepage "https://github.com/bigduu/Jiandu"

  if Homebrew::SimulateSystem.simulating_or_running_on_macos?
    url "https://github.com/bigduu/Jiandu/releases/download/v0.8.0/jiandu-v0.8.0-universal-apple-darwin.tar.gz"
    sha256 "b86da32b263251ee8cd5b1565045e00909c0595fb5e1fb98cd8ffacec4f7107c"
  else
    url "https://github.com/bigduu/Jiandu/archive/refs/tags/v0.8.0.tar.gz"
    sha256 "fb798621d8d95c5a7e2e17b088ac71917db54f876005c678d375a0dd020a7d1e"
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
