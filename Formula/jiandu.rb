class Jiandu < Formula
  desc "Filesystem memory and MCP server for AI agents"
  homepage "https://github.com/bigduu/Jiandu"

  if Homebrew::SimulateSystem.simulating_or_running_on_macos?
    url "https://github.com/bigduu/Jiandu/releases/download/v0.10.1/jiandu-v0.10.1-universal-apple-darwin.tar.gz"
    sha256 "df91f936f58b5793380b24a74c8dc5705e9b21147e35b9b3fb0f0dd3c03aa1fd"
  else
    url "https://github.com/bigduu/Jiandu/archive/refs/tags/v0.10.1.tar.gz"
    sha256 "934c5c2c3b1e5381eb6ad2685b45297792bf2b1725616cd06ff7ddea70d534eb"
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
