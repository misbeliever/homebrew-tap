# Homebrew formula for `brew tap misbeliever/tap && brew install trm`
class Trm < Formula
  desc "Fast, zero-dependency Rust CLI that trims shell output for AI coding agents"
  homepage "https://github.com/misbeliever/shell-trim"
  version "0.3.14"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/misbeliever/shell-trim/releases/download/v#{version}/trm-macos-arm64.tar.gz"
      sha256 "3416578b40e1e946a8904632a2f519e88618d1afa1affd14150eeeb73721ef9e"
    end
    on_intel do
      url "https://github.com/misbeliever/shell-trim/releases/download/v#{version}/trm-macos-x86_64.tar.gz"
      sha256 "a5445fabb6a6c933f32af8e1883e3542698ed390be248842933365eb84780af5"
    end
  end

  on_linux do
    url "https://github.com/misbeliever/shell-trim/releases/download/v#{version}/trm-linux-x86_64.tar.gz"
    sha256 "28e2aea84a79e6a70c3595b213625f48b132980f58a3cba029d621211cccc920"
  end

  depends_on "ripgrep"

  def install
    bin.install "trm"
  end

  test do
    assert_match "trm #{version}", shell_output("#{bin}/trm --version")
  end
end
