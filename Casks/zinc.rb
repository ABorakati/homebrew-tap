cask "zinc" do
  version "0.10.0"
  sha256 "d565131d3fe61ec6528c23200b1cc09ae80812a732b8d098a4dbb4027ed73c56"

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
