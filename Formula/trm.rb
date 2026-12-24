# Homebrew formula for `brew tap misbeliever/tap && brew install trm`
class Trm < Formula
  desc "Fast, zero-dependency Rust CLI that trims shell output for AI coding agents"
  homepage "https://github.com/misbeliever/shell-trim"
  version "0.3.40"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/misbeliever/shell-trim/releases/download/v#{version}/trm-macos-arm64.tar.gz"
      sha256 "ad35f6a11a1eb3377cd419d6372ce83c7c8d89577ce1ce23f7a1b18ef4504cb1"
    end
    on_intel do
      url "https://github.com/misbeliever/shell-trim/releases/download/v#{version}/trm-macos-x86_64.tar.gz"
      sha256 "747ccaded44b9b31590f163315635d4072299c88779baa0acea88621d7f7bd1b"
    end
  end

  on_linux do
    url "https://github.com/misbeliever/shell-trim/releases/download/v#{version}/trm-linux-x86_64.tar.gz"
    sha256 "ee65c6855270c01985b3a8c53d15db071394c8f908c06194b20a97a3ea4ee0c6"
  end

  depends_on "ripgrep"

  def install
    bin.install "trm"
  end

  test do
    assert_match "trm #{version}", shell_output("#{bin}/trm --version")
  end
end
