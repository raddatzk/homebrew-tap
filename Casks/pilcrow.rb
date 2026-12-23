cask "pilcrow" do
  version "1.1.0"
  sha256 "b3c6fc7694dfebd131d4865c092ef5bd4e6f05cdc6e0fc7687d1a320c11b9ff4"

  url "https://github.com/raddatzk/pilcrow/releases/download/v#{version}/pilcrow-#{version}.zip"
  name "pilcrow"
  desc "Menu bar app that turns Markdown typed in Apple Notes into Notes formatting"
  homepage "https://github.com/raddatzk/pilcrow"

  # The app updates itself with Sparkle; `brew upgrade` leaves it alone unless --greedy.
  auto_updates true
  # arm64 only, like the release build. The app itself requires macOS 27 (LSMinimumSystemVersion).
  depends_on arch: :arm64

  app "pilcrow.app"

  # brew runs uninstall on upgrades too; quit the app so the new bundle is not replaced underneath it.
  uninstall quit: "me.raddatz.pilcrow"

  # Kept otherwise: the templates folder holds the user's own files.
  zap trash: [
    "~/Library/Application Support/pilcrow",
    "~/Library/Caches/me.raddatz.pilcrow",
    "~/Library/HTTPStorages/me.raddatz.pilcrow",
    "~/Library/Preferences/me.raddatz.pilcrow.plist",
  ]

  caveats <<~EOS
    pilcrow runs in the menu bar (no Dock icon). On first launch it asks for
    Device Control (System Settings › Privacy & Security › Device Control and
    Data Access) so it can read the text around the cursor in Notes.
  EOS
end
