cask "anylist" do
  version "0.1.0"
  sha256 "7f8d36f27f428ae86b7290030f6cd3af447ca15b7e66c35e8ac8d59e7c52ea87"

  url "https://github.com/sth2258/anylist-desktop/releases/download/v#{version}/AnyList-#{version}-arm64.dmg",
      verified: "github.com/sth2258/anylist-desktop/"
  name "AnyList"
  desc "Unofficial desktop app for managing AnyList lists, recipes, and meal plans"
  homepage "https://github.com/sth2258/anylist-desktop"

  depends_on arch:  :arm64
  depends_on macos: ">= :big_sur"

  app "AnyList.app"

  # The app is not notarized (built without an Apple Developer ID), so remove the
  # quarantine attribute after install to keep Gatekeeper from blocking it.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/AnyList.app"]
  end

  zap trash: [
    "~/Library/Application Support/AnyList",
    "~/Library/Preferences/com.sth2258.anylist.plist",
    "~/Library/Saved Application State/com.sth2258.anylist.savedState",
  ]
end
