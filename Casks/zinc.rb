cask "zinc" do
  version "0.9.5"
  sha256 "7c4fdebe0a9c80d384e9571510493ae9df1bfa690100117078d10e687ee7500b"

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
