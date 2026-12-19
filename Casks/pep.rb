cask "pep" do
  version "0.2.0"
  sha256 "2e4b21c348581643ea00c72a2df79d263fd87ec9febd88b43bc683e8c2c646dc"

  url "https://github.com/raddatzk/pep/releases/download/v#{version}/pep-#{version}.zip"
  name "pep"
  desc "Menu bar button that keeps the Mac awake"
  homepage "https://github.com/raddatzk/pep"

  # The app updates itself with Sparkle; brew compares the installed app, not just its own record.
  auto_updates true
  # arm64 only, like the release build. The app itself requires macOS 26 (LSMinimumSystemVersion).
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "pep.app"

  # brew runs uninstall on upgrades too; quit the app so the new bundle is not replaced underneath it.
  uninstall quit: "me.raddatz.pep"

  zap trash: [
    "~/Library/Caches/me.raddatz.pep",
    "~/Library/HTTPStorages/me.raddatz.pep",
    "~/Library/Preferences/me.raddatz.pep.plist",
  ]

  caveats <<~EOS
    pep runs in the menu bar (no Dock icon): click to keep the Mac awake, right
    click for Open at Login, Check for Updates and Quit. It updates
    only when you ask it to; `brew upgrade` works too.
  EOS
end
