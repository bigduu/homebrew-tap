cask "bamboo" do
  version "2026.12.3"
  sha256 "2e2859dcebb420c392b8363acd8e0a9e0521edc5456f119d15c3bfb788961ff4"

  url "https://github.com/bigduu/lotus-next/releases/download/native-preview-#{version}/Bamboo-#{version}-macos-aarch64.tar.gz"
  name "Bamboo"
  desc "Native desktop AI agent with the Lotus preview interface"
  homepage "https://github.com/bigduu/lotus-next"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Bamboo.app"

  caveats <<~EOS
    This preview is ad hoc signed and has not been notarized by Apple.
    macOS may block the first launch. Review the release before opening:
    https://github.com/bigduu/lotus-next/releases/tag/native-preview-#{version}
  EOS
end
