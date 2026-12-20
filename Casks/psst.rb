cask "psst" do
  version "0.1.1"
  sha256 "336a465f038d48b47d052e3891767d7fd59f7ffbff85b36a5340171b633bd266"

  url "https://github.com/misbeliever/Psst/releases/download/v#{version}/Psst-arm64.zip"
  name "Psst"
  desc "Keyboard launcher for apps and System Settings"
  homepage "https://github.com/misbeliever/Psst"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Psst.app"

  uninstall quit: "local.psst.launcher"
end
