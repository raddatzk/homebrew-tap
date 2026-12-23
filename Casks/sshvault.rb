cask "sshvault" do
  version "1.2.0"
  sha256 "1236288f3fc9e712944b566f464984282d68c6bee3adfefdbd8c3da033ae4aa8"

  url "https://github.com/raddatzk/sshvault/releases/download/v#{version}/sshvault-#{version}.zip"
  name "sshvault"
  desc "SSH agent with an encrypted iCloud Drive vault and Touch ID approval"
  homepage "https://github.com/raddatzk/sshvault"

  # The app updates itself with Sparkle; `brew upgrade` leaves it alone unless --greedy.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "sshvault.app"
  # The CLI from inside the app; it finds its helper next to its real path.
  binary "#{appdir}/sshvault.app/Contents/Helpers/sshvault"

  # brew runs uninstall on upgrades too. "launchctl" would boot the agent's job out there, and it
  # stayed stopped until the next login (the login item stays enabled), so the job is removed only
  # by zap. "signal" is skipped on upgrade and reinstall: uninstall stops the agent (it exits 0 on
  # TERM, so launchd does not start it again).
  uninstall quit:   "me.raddatz.sshvault",
            signal: [["TERM", "me.raddatz.sshvault.agent"]]

  # An upgrade replaces the bundle under the running agent, and the new helper no longer trusts
  # the old process (its binary is gone): restart it from the new bundle. Fails quietly when the
  # agent is not registered (fresh install, agent turned off).
  postflight_steps do
    run "/bin/launchctl",
        args:         ["kickstart", "-k", "gui/#{Process.uid}/me.raddatz.sshvault.agent"],
        must_succeed: false,
        print_stderr: false
  end

  # ~/Library/Application Support/sshvault is kept on purpose: it holds this Mac's binding to the
  # vault (the device key itself is in the keychain). To leave the vault: sshvault reset first.
  zap launchctl: "me.raddatz.sshvault.agent",
      trash:     [
        "~/.ssh/sshvault",
        "~/.ssh/sshvault.sock",
        "~/Library/Logs/sshvault",
      ]

  caveats <<~EOS
    Open sshvault and set up this Mac (new vault, join from another Mac, or the
    recovery passphrase), then turn on Settings → Agent → "Run the agent at login".
    Add at the very top of ~/.ssh/config:
      Include ~/.ssh/sshvault/config

    Coming from the formula? Stop its agent first: brew services stop sshvault
  EOS
end
