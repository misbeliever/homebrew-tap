cask "psst" do
  version "0.1.2"
  sha256 "92994408673f89cdaf01ddc6d933fb5adadb535d1f127fe3e8e6a4ff665ad148"

  url "https://github.com/misbeliever/Psst/releases/download/v#{version}/Psst-arm64.zip"
  name "Psst"
  desc "Keyboard launcher for apps and System Settings"
  homepage "https://github.com/misbeliever/Psst"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Psst.app"

  uninstall quit: "local.psst.launcher"
end
