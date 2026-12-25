cask "psst" do
  version "0.1.7"
  sha256 "da6645c6ed6fb5b43ac1289441f4520e5f6e7c95192146b41a4349ddae80be67"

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
