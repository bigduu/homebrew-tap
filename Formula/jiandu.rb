class Jiandu < Formula
  desc "Filesystem memory and MCP server for AI agents"
  homepage "https://github.com/bigduu/Jiandu"

  if Homebrew::SimulateSystem.simulating_or_running_on_macos?
    url "https://github.com/bigduu/Jiandu/releases/download/v0.5.2/jiandu-v0.5.2-universal-apple-darwin.tar.gz"
    sha256 "e410024c5a1bca11165576d2e36ae635f63431c4ff1ba0eabb87c7eb4d09cc28"
  else
    url "https://github.com/bigduu/Jiandu/archive/refs/tags/v0.5.2.tar.gz"
    sha256 "f7a29f2fa61c581839763891ad578a87ac00303eee0035960810996193eba8c5"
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
