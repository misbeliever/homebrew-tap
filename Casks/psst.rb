cask "psst" do
  version "0.1.5"
  sha256 "2099218e86575208182684b6dcc0022cfab361f323beab318fb70edacfdc0944"

  url "https://github.com/misbeliever/Psst/releases/download/v#{version}/Psst-arm64.zip"
  name "Psst"
  desc "Keyboard launcher for apps and System Settings"
  homepage "https://github.com/misbeliever/Psst"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Psst.app"

  uninstall quit: "local.psst.launcher"
end
