cask "ouvi" do
  version "1.8.1"
  sha256 "9e9d249f377c925d44528370cc641b54bcc88468e343ea307f6cf80dfd03125f"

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
    ouvi is signed with a Developer ID and notarized by Apple. The first time
    you open it, and after each upgrade, macOS asks whether to open an app
    downloaded from the internet; click Open.

    Optional: "Dictate into apps" (off by default, Settings › Shortcuts)
    pastes into the focused app and needs Accessibility permission in
    System Settings › Privacy & Security › Accessibility (on macOS 27,
    System & App Protection Override). If it stops pasting after the first
    upgrade from a version before 1.8.1, remove ouvi from that list and
    allow it again. See https://github.com/mattjmcnaughton/ouvi/blob/main/docs/PERMISSIONS.md

    To also delete ouvi's API keys from the Keychain, run
    `ouvi uninstall --yes` before `brew uninstall --zap ouvi`.
  EOS
end
