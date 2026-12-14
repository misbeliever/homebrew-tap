cask "psst" do
  version "0.1.0"
  sha256 "c8632dbf793ad664fd25a6ed9eadb1685276e8c36232909fc9fc62a9057e8628"

  url "https://github.com/misbeliever/Psst/releases/download/v#{version}/Psst-arm64.zip"
  name "Psst"
  desc "Keyboard launcher for apps and System Settings"
  homepage "https://github.com/misbeliever/Psst"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Psst.app"
end
