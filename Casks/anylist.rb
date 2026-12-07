cask "anylist" do
  version "0.1.4"
  sha256 "821c36f6ef72140b606b8a3beb5ac28686d20c127c4f8d6e79dc0ff19febdad6"

  url "https://github.com/sth2258/anylist-desktop/releases/download/v#{version}/AnyList-#{version}-arm64.dmg"
  name "AnyList"
  desc "Unofficial desktop app for managing AnyList lists, recipes, and meal plans"
  homepage "https://github.com/sth2258/anylist-desktop"

  depends_on arch: :arm64
  depends_on :macos

  app "AnyList.app"

  # The app is ad-hoc signed but not notarized (no Apple Developer ID), so remove the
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
