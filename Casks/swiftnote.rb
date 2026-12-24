cask "swiftnote" do
  version "1.7.1"
  sha256 "7236cb585e6c39ac38b9e9f8ec45b48379115f3f3bced0cf84870274e4164bda"

  url "https://github.com/TheShadowNinjaGMD/SwiftNote/releases/download/v#{version}/SwiftNote-#{version}.zip"
  name "SwiftNote"
  desc "Quick-note app that lives in the macOS menu bar"
  homepage "https://github.com/TheShadowNinjaGMD/SwiftNote"

  livecheck do
    url :url
    strategy :github_latest
  end

  # SwiftNote updates itself with Sparkle.
  auto_updates true
  # SwiftNote needs macOS 27; Homebrew only knows release names up to the one it ships with, so this is the closest floor.
  depends_on macos: :tahoe

  app "SwiftNote.app"

  caveats <<~EOS
    SwiftNote isn't notarised yet, so macOS may refuse to open it the first time.
    If that happens, run this once:
      xattr -dr com.apple.quarantine /Applications/SwiftNote.app
  EOS

  # Your notes in ~/Library/Application Support/SwiftNote and ~/Desktop/Swiftnote are deliberately left alone.
  zap trash: [
    "~/Library/Caches/com.anaypatro.SwiftNote",
    "~/Library/Preferences/com.anaypatro.SwiftNote.plist",
    "~/Library/Saved Application State/com.anaypatro.SwiftNote.savedState",
  ]
end
