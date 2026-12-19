cask "ouvi" do
  version "1.5.0"
  sha256 "7a02dd50974035de5717fdda2373a46e719ce4f29326f9e3ae69ab530764fa55"

  url "https://github.com/mattjmcnaughton/ouvi/releases/download/v#{version}/ouvi-#{version}.zip"
  name "ouvi"
  desc "Menu bar dictation app"
  homepage "https://github.com/mattjmcnaughton/ouvi"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "ouvi.app"
  binary "#{appdir}/ouvi.app/Contents/Helpers/ouvi"

  uninstall quit: "com.mattjmcnaughton.ouvi"

  zap trash: [
    "~/.config/ouvi",
    "~/.local/state/ouvi",
  ]

  caveats <<~EOS
    ouvi is not notarized by Apple, so macOS blocks its first launch with
    "“ouvi” Not Opened. Apple could not verify “ouvi” is free of malware".
    Click Done, then allow it in either of these ways:

      1. Soon after that attempt, open System Settings › Privacy & Security,
         scroll to Security, click Open Anyway next to
         "“ouvi” was blocked to protect your Mac", then click Open Anyway
         again. This path ends with a prompt for an administrator name
         and password.

      2. Or run this, which skips all of the above:
           xattr -dr com.apple.quarantine #{appdir}/ouvi.app

    The ouvi command-line helper works without this step.

    Homebrew puts the quarantine flag back on every upgrade, so after
    `brew upgrade` you allow ouvi again the same way. Upgrades started from
    ouvi's menu (Check for Updates…) remove the flag for you.

    Optional: "Dictate into apps" (off by default, Settings › Shortcuts)
    pastes into the focused app and needs Accessibility permission in
    System Settings › Privacy & Security › Accessibility (on macOS 27,
    System & App Protection Override). macOS grants it to one build, so if
    it stops pasting after an upgrade, remove ouvi from that list and allow
    it again. See https://github.com/mattjmcnaughton/ouvi/blob/main/docs/PERMISSIONS.md

    To also delete ouvi's API keys from the Keychain, run
    `ouvi uninstall --yes` before `brew uninstall --zap ouvi`.
  EOS
end
