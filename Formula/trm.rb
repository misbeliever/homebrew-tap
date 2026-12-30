# Homebrew formula for `brew tap misbeliever/tap && brew install trm`
class Trm < Formula
  desc "Fast, zero-dependency Rust CLI that trims shell output for AI coding agents"
  homepage "https://github.com/misbeliever/shell-trim"
  version "0.3.46"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/misbeliever/shell-trim/releases/download/v#{version}/trm-macos-arm64.tar.gz"
      sha256 "f83f3d67594af706834e4b5a01a3ed701e7f48d8961ec0773d8ce3cc413f6fa7"
    end
    on_intel do
      url "https://github.com/misbeliever/shell-trim/releases/download/v#{version}/trm-macos-x86_64.tar.gz"
      sha256 "4416e5e07fdfbd25f002ec46934c71778b7e8c33937d3aa62fee5da26890942d"
    end
  end

  on_linux do
    url "https://github.com/misbeliever/shell-trim/releases/download/v#{version}/trm-linux-x86_64.tar.gz"
    sha256 "46a8cc9de4ad64f79551e13fae0e78179d47911a6647b670efab4eb7247c21fa"
  end

  depends_on "ripgrep"

  def install
    bin.install "trm"
  end

  test do
    assert_match "trm #{version}", shell_output("#{bin}/trm --version")
  end
end
