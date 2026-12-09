cask "pilcrow" do
  version "0.1.0"
  sha256 "26f7f099e98dd66ff45ebb0db61943f59bac9b9f27731aa546ffec00c80d829e"

  url "https://github.com/raddatzk/pilcrow/releases/download/v#{version}/pilcrow-#{version}.zip"
  name "pilcrow"
  desc "Menu bar app that turns Markdown typed in Apple Notes into Notes formatting"
  homepage "https://github.com/raddatzk/pilcrow"

  # arm64 only, like the release build. The app itself requires macOS 27 (LSMinimumSystemVersion).
  depends_on arch: :arm64

  app "pilcrow.app"

  # brew runs uninstall on upgrades too; quit the app so the new bundle is not replaced underneath it.
  uninstall quit: "me.raddatz.pilcrow"

  # Kept otherwise: the templates folder holds the user's own files.
  zap trash: [
    "~/Library/Application Support/pilcrow",
    "~/Library/Preferences/me.raddatz.pilcrow.plist",
  ]

  caveats <<~EOS
    pilcrow runs in the menu bar (no Dock icon). On first launch it asks for
    Device Control (System Settings › Privacy & Security › Device Control and
    Data Access) so it can read the text around the cursor in Notes.
  EOS
end
