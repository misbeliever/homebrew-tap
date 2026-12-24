cask "psst" do
  version "0.1.4"
  sha256 "57ecf8cda67289e070680607f036532e1f567fa4bced6cfc639bcd0983d62ecb"

  url "https://github.com/misbeliever/Psst/releases/download/v#{version}/Psst-arm64.zip"
  name "Psst"
  desc "Keyboard launcher for apps and System Settings"
  homepage "https://github.com/misbeliever/Psst"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Psst.app"

  uninstall quit: "local.psst.launcher"
end
