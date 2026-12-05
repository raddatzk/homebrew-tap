cask "shareparty" do
  version "0.3.2"
  sha256 "5941a9f5a03639a0f572f46e54272d82b0825a48a5653d0faa01e70103b0ae7d"

  url "https://github.com/raddatzk/shareparty/releases/download/v#{version}/shareparty-#{version}.zip"
  name "shareparty"
  desc "Menu bar hub to exchange files and text with other devices over a local HTTPS web UI"
  homepage "https://github.com/raddatzk/shareparty"

  # arm64 only, like the release build. The app itself requires macOS 26 (LSMinimumSystemVersion).
  depends_on arch: :arm64

  app "shareparty.app"

  # brew runs uninstall on upgrades too; quit the app so the new bundle is not replaced underneath it.
  uninstall quit: "me.raddatz.shareparty"

  # Kept on purpose otherwise: the activity database and uploaded files. The login password and the
  # local CA live in the login keychain and are not removed here.
  zap trash: [
    "~/Library/Application Support/shareparty",
    "~/Library/Logs/shareparty",
  ]

  caveats <<~EOS
    shareparty runs in the menu bar (no Dock icon). Open it from Launchpad, set a
    password, then open the shown address in a browser on your other device. The
    first time a device connects, allow incoming connections if macOS asks.

    The password and the local CA are stored in your login keychain.
  EOS
end
