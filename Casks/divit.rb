cask "divit" do
  version "1.0.2"
  sha256 "5f7a52cf81c9a5a04818bcbdff7120b045bbb73ce0ac13d026ce01e3630bca2e"

  url "https://github.com/joshuahiggins/divit/releases/download/v#{version}/Divit-#{version}.dmg"
  name "Divit"
  desc "Lightweight multi-display window manager for macOS"
  homepage "https://github.com/joshuahiggins/divit"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Divit.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "#{appdir}/Divit.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/Divit",
    "~/Library/Preferences/com.joshuahiggins.divit.plist",
  ]
end
