cask "pasteback" do
  version "0.1.0"
  sha256 "1b8ba447ca2169a9b949c9812b8c25edb61f661c516fd31dc06db6cc25dd4958"

  url "https://github.com/srq95/pasteback/releases/download/v#{version}/PasteBack-#{version}.dmg"
  name "PasteBack"
  desc "Clipboard history on a hotkey, like Windows' Win+V"
  homepage "https://github.com/srq95/pasteback"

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
