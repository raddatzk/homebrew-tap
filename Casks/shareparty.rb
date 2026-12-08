cask "shareparty" do
  version "0.3.10"
  sha256 "904f70b154006da5e698fc65e87c14699cb32cdb536c1b6de52be8cf7918a633"

  url "https://github.com/raddatzk/shareparty/releases/download/v#{version}/shareparty-#{version}.zip"
  name "shareparty"
  desc "Menu bar hub to exchange files and text with other devices over a local HTTPS web UI"
  homepage "https://github.com/raddatzk/shareparty"

  # arm64 only, like the release build. The app itself requires macOS 26 (LSMinimumSystemVersion).
  depends_on arch: :arm64

  app "shareparty.app"

  # brew runs uninstall on upgrades too; quit the app so the new bundle is not replaced underneath it.
  uninstall quit: "me.raddatz.shareparty"

  # Kept on purpose otherwise: the activity database and uploaded files. The secrets (password hash,
  # local CA, content key) live in the Keychain, readable only by shareparty, and are not removed here.
  zap trash: [
    "~/Library/Application Support/shareparty",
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
