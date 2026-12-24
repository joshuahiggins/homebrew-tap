cask "divit" do
  version "1.0.1"
  sha256 "2be377f2ba25f36f5f51d8870e70ef04933170e2daa33ab2caa5ade5fe7e28bf"

  url "https://github.com/joshuahiggins/divit/releases/download/v#{version}/Divit-#{version}.dmg"
  name "Divit"
  desc "Lightweight multi-display window manager for macOS"
  homepage "https://github.com/joshuahiggins/divit"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Divit.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Divit.app"]
  end

  zap trash: [
    "~/Library/Application Support/Divit",
    "~/Library/Preferences/com.joshuahiggins.divit.plist",
  ]
end
