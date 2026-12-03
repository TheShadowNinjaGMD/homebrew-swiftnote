cask "swiftnote" do
  version "1.3.1"
  sha256 "762ad656d0ccc4c2f13cc80c22035a916c7640f33999bed14bce4555938d240a"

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
  depends_on macos: :sonoma

  app "SwiftNote.app"

  # SwiftNote isn't notarised yet, so macOS would otherwise refuse to open it the first time.
  postflight_steps do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/SwiftNote.app"],
                   sudo: false
  end

  # Your notes in ~/Library/Application Support/SwiftNote and ~/Desktop/Swiftnote are deliberately left alone.
  zap trash: [
    "~/Library/Caches/com.anaypatro.SwiftNote",
    "~/Library/Preferences/com.anaypatro.SwiftNote.plist",
    "~/Library/Saved Application State/com.anaypatro.SwiftNote.savedState",
  ]
end
