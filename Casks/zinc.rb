cask "zinc" do
  version "0.10.2"
  sha256 "248a2e50c9a0efd2bfae29be55d5a6bad5d53a01e64093d85ad2a3589dcc9903"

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
