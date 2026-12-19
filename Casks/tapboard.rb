cask "tapboard" do
  version "1.0.1"
  sha256 "ceaf20cf7552f5735a808342028f630e35f6199c19b0a4a3b3c277c7d82aabc4"

  url "https://github.com/raddatzk/tapboard/releases/download/v#{version}/tapboard-#{version}.zip"
  name "tapboard"
  desc "Menu bar app that turns the trackpad into a control surface"
  homepage "https://github.com/raddatzk/tapboard"

  # The app updates itself with Sparkle; `brew upgrade` leaves it alone unless --greedy.
  auto_updates true
  # arm64 only, like the release build. The app itself requires macOS 26 (LSMinimumSystemVersion).
  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "tapboard.app"

  # brew runs uninstall on upgrades too; quit the app so the new bundle is not replaced underneath it.
  uninstall quit: "me.raddatz.tapboard"

  zap trash: [
    "~/Library/Application Support/tapboard",
    "~/Library/Caches/me.raddatz.tapboard",
    "~/Library/HTTPStorages/me.raddatz.tapboard",
    "~/Library/Preferences/me.raddatz.tapboard.plist",
  ]

  caveats <<~EOS
    tapboard runs in the menu bar (no Dock icon). On first start it asks for
    "Device Control and Data Access" ("Accessibility" on macOS 26) in System
    Settings → Privacy & Security, which it needs to hold the pointer still while
    you use an edge. It updates itself; `brew upgrade` leaves it alone.
  EOS
end
