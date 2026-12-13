cask "pasteback" do
  version "0.3.0"
  sha256 "46c1d679cba384d751813174f82c44e98560f57031d8be375f612e4a313adc89"

  url "https://github.com/srq95/pasteback/releases/download/v#{version}/PasteBack-#{version}.dmg"
  name "PasteBack"
  desc "Clipboard history on a hotkey, like Windows' Win+V"
  homepage "https://github.com/srq95/pasteback"

  auto_updates true
  depends_on macos: :sonoma

  app "PasteBack.app"

  zap trash: [
    "~/Library/Application Support/io.github.srq95.pasteback",
    "~/Library/Preferences/io.github.srq95.pasteback.plist",
  ]

  caveats <<~EOS
    PasteBack isn't notarized by Apple. If macOS blocks it, open
    System Settings > Privacy & Security and click "Open Anyway", or run:
      xattr -dr com.apple.quarantine #{appdir}/PasteBack.app
  EOS
end
