cask "shareparty" do
  version "1.1.0"
  sha256 "44c778f3a15e84da4204024a60c473fcd92bcdadd361a365f9b1fe768deabbea"

  url "https://github.com/raddatzk/shareparty/releases/download/v#{version}/shareparty-#{version}.zip"
  name "shareparty"
  desc "Menu bar hub to exchange files and text with other devices over a local HTTPS web UI"
  homepage "https://github.com/raddatzk/shareparty"

  # The app updates itself with Sparkle; `brew upgrade` leaves it alone unless --greedy.
  auto_updates true
  # arm64 only, like the release build. The app itself requires macOS 26 (LSMinimumSystemVersion).
  depends_on arch: :arm64

  app "shareparty.app"

  # brew runs uninstall on upgrades too; quit the app so the new bundle is not replaced underneath it.
  uninstall quit: "me.raddatz.shareparty"

  # Kept on purpose otherwise: the activity database and uploaded files. The secrets (password hash,
  # local CA, content key) live in the Keychain, readable only by shareparty, and are not removed here.
  zap trash: [
    "~/Library/Application Support/shareparty",
    "~/Library/Caches/me.raddatz.shareparty", # Sparkle's downloaded updates
    "~/Library/Group Containers/group.me.raddatz.shareparty",
    "~/Library/Logs/shareparty",
  ]

  caveats <<~EOS
    shareparty runs in the menu bar (no Dock icon). Open it from Launchpad, set a
    password, then open the shown address in a browser on your other device. The
    first time a device connects, allow incoming connections if macOS asks.

    The password and the local CA are kept in the Keychain, readable only by
    shareparty. An upgrade quits the app; start it again from Launchpad.
  EOS
end
