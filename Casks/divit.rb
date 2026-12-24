cask "divit" do
  version "1.0.0"
  sha256 "d74ab4ed0cdd201332d0c2009ea465fb88467552b334628654aad0e5f636a837"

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
