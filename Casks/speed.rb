cask "speed" do
  version "0.1.1"
  sha256 "3770c3825acfafb2c710cb86e4b672045ce1ab0c39585df4625c06fa7e8870cd"

  url "https://github.com/raddatzk/speed/releases/download/v#{version}/speed-#{version}.zip"
  name "speed"
  desc "Menu bar button that keeps the Mac awake"
  homepage "https://github.com/raddatzk/speed"

  # The app updates itself with Sparkle; brew compares the installed app, not just its own record.
  auto_updates true
  # arm64 only, like the release build. The app itself requires macOS 26 (LSMinimumSystemVersion).
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "speed.app"

  # brew runs uninstall on upgrades too; quit the app so the new bundle is not replaced underneath it.
  uninstall quit: "me.raddatz.speed"

  zap trash: [
    "~/Library/Caches/me.raddatz.speed",
    "~/Library/HTTPStorages/me.raddatz.speed",
    "~/Library/Preferences/me.raddatz.speed.plist",
  ]

  caveats <<~EOS
    speed runs in the menu bar (no Dock icon): click to keep the Mac awake, right
    click for Open at Login, Check for Updates and Quit. It updates
    only when you ask it to; `brew upgrade` works too.
  EOS
end
