class Psst < Formula
  desc "Keyboard launcher for apps and System Settings"
  homepage "https://github.com/misbeliever/Psst"
  url "https://github.com/misbeliever/Psst/archive/refs/tags/v0.1.7.tar.gz"
  sha256 "b8cadcf04982068d48e7429371ee03adbcedde744e8fef48b2e27b20490e1e47"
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
