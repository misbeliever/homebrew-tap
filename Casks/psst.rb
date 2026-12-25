cask "psst" do
  version "0.1.6"
  sha256 "b3c3266801776d6c36ca5dad4ef6e82131343e97e6016981bdd66fd4c140d591"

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
