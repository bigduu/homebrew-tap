class Jiandu < Formula
  desc "Filesystem memory and MCP server for AI agents"
  homepage "https://github.com/bigduu/Jiandu"

  if Homebrew::SimulateSystem.simulating_or_running_on_macos?
    url "https://github.com/bigduu/Jiandu/releases/download/v0.10.0/jiandu-v0.10.0-universal-apple-darwin.tar.gz"
    sha256 "ff1cdf2c36374b05fee5bffb8e1963552e435f4cba7a0748159835a200697d77"
  else
    url "https://github.com/bigduu/Jiandu/archive/refs/tags/v0.10.0.tar.gz"
    sha256 "62c92153c734d08e057e9b0d74e35f12357ecbe80b0942c135af26fb3a4e6733"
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
