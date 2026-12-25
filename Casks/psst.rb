cask "psst" do
  version "0.1.8"
  sha256 "cf736a8e3d30e4ed2199f0db68ed36b6be76c9168d1ea94d53e5898d151e387e"

  url "https://github.com/misbeliever/Psst/releases/download/v#{version}/Psst-arm64.zip"
  name "Psst"
  desc "Keyboard launcher for apps and System Settings"
  homepage "https://github.com/misbeliever/Psst"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Psst.app"

  uninstall quit: "local.psst.launcher"

  zap trash: [
    "~/Library/Application Support/Psst",
    "~/Library/LaunchAgents/local.psst.launcher.login.plist",
    "~/Library/LaunchAgents/local.psst.launcher.homebrew.plist",
    "~/Library/Preferences/local.psst.launcher.plist",
    "~/Library/Preferences/local.psst.launcher.formula.plist",
  ]
end
