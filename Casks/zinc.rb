cask "zinc" do
  version "0.9.3"
  sha256 "c8d854de540ec3d919a24c6c6e1e0f9a3aae91eb6d190bd158d578a11494e64c"

  url "https://github.com/ABorakati/zinc/releases/download/v#{version}/Zinc-osx-arm64-Portable.zip"
  name "Zinc"
  desc "Zotero-compatible reference manager"
  homepage "https://github.com/ABorakati/zinc"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Zinc.app"
  binary "#{appdir}/Zinc.app/Contents/MacOS/zinc"

  caveats <<~EOS
    Zinc is not notarized yet. If macOS blocks it, open
    System Settings > Privacy & Security and click "Open Anyway".
  EOS
end
