cask "swiftnote" do
  version "1.5.4"
  sha256 "75c1ad1cb7833e2f17628edd46b8f0a1bc211b74af8fbd90cceddcdeb322dd50"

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

  # SwiftNote isn't notarised yet, so macOS would otherwise refuse to open it the first time.
  postflight_steps do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/SwiftNote.app"],
                   must_succeed: false
  end

  # Your notes in ~/Library/Application Support/SwiftNote and ~/Desktop/Swiftnote are deliberately left alone.
  zap trash: [
    "~/Library/Caches/com.anaypatro.SwiftNote",
    "~/Library/Preferences/com.anaypatro.SwiftNote.plist",
    "~/Library/Saved Application State/com.anaypatro.SwiftNote.savedState",
  ]
end
