cask "zinc" do
  version "0.9.4"
  sha256 "71d6414377dae03e083a50851fbc4b8f6d931927e9d4c6fc5677ff423f8d5778"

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
