cask "psst" do
  version "0.1.9"
  sha256 "d4db9b3caecba2eea80d3b0e0cc93c0eb42c33dece2ecb6f94c37cc4570f9aec"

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
