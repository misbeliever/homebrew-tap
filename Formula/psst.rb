class Psst < Formula
  desc "Keyboard launcher for apps and System Settings"
  homepage "https://github.com/misbeliever/Psst"
  url "https://github.com/misbeliever/Psst/archive/refs/tags/v0.1.3.tar.gz"
  sha256 "45c0c809ce72bf39968e5c8923ca7367efb41992d173776594cf4ca313b11de9"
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
