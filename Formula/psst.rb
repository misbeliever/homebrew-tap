class Psst < Formula
  desc "Keyboard launcher for apps and System Settings"
  homepage "https://github.com/misbeliever/Psst"
  url "https://github.com/misbeliever/Psst/archive/refs/tags/v0.1.9.tar.gz"
  sha256 "7b500c48698743f1f238f1051ee97b4f7205d3a2b135ae98ac6adbb4defa7b7e"
  license "GPL-3.0-only"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  def install
    system "./build.sh"
    libexec.install "build/Psst.app"
    (bin/"psst").write <<~SH
      #!/bin/sh
      exec /usr/bin/open "#{opt_libexec}/Psst.app"
    SH
  end

  test do
    app = libexec/"Psst.app"
    assert_path_exists app/"Contents/MacOS/Psst"
    system "/usr/bin/codesign", "--verify", "--deep", "--strict", app
  end
end
