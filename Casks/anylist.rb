cask "anylist" do
  version "0.1.1"
  sha256 "d0eaceb79073db522957f7de716c9f9668429bae58c2d9783a93f5b7648406a1"

  url "https://github.com/sth2258/anylist-desktop/releases/download/v#{version}/AnyList-#{version}-arm64.dmg"
  name "AnyList"
  desc "Unofficial desktop app for managing AnyList lists, recipes, and meal plans"
  homepage "https://github.com/sth2258/anylist-desktop"

  depends_on arch: :arm64
  depends_on :macos

  app "AnyList.app"

  # The app is not notarized (built without an Apple Developer ID), so remove the
  # quarantine attribute after install to keep Gatekeeper from blocking it.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/AnyList.app"]
  end

  zap trash: [
    "~/Library/Application Support/AnyList",
    "~/Library/Preferences/com.sth2258.anylist.plist",
    "~/Library/Saved Application State/com.sth2258.anylist.savedState",
  ]
end
