cask "psst" do
  version "0.1.3"
  sha256 "979b3716df9d72512c68ce3e4aace4015c164caf0e01bfbce1b504907dbba7ff"

  url "https://github.com/misbeliever/Psst/releases/download/v#{version}/Psst-arm64.zip"
  name "Psst"
  desc "Keyboard launcher for apps and System Settings"
  homepage "https://github.com/misbeliever/Psst"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Psst.app"

  uninstall quit: "local.psst.launcher"
end
