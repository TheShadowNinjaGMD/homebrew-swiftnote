cask "swiftnote" do
  version "1.2.2"
  sha256 "e37bf2718824c64e1bf24e27dd9133547944ba047fe126532bf165c35b472fbe"

  url "https://github.com/TheShadowNinjaGMD/SwiftNote/releases/download/v#{version}/SwiftNote-#{version}.zip"
  name "SwiftNote"
  desc "Menu bar notes app with live Markdown, sticky notes and dictation"
  homepage "https://github.com/TheShadowNinjaGMD/SwiftNote"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "SwiftNote.app"

  # Not notarised yet: clear the quarantine flag so macOS opens it the first time.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/SwiftNote.app"],
                   must_succeed: false
  end

  # Your own data (notes, presets) is deliberately left in place.
  zap trash: [
    "~/Library/Caches/com.anaypatro.SwiftNote",
    "~/Library/Preferences/com.anaypatro.SwiftNote.plist",
    "~/Library/Saved Application State/com.anaypatro.SwiftNote.savedState",
  ]
end
