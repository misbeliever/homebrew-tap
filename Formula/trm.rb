# Homebrew formula for `brew tap misbeliever/tap && brew install trm`
class Trm < Formula
  desc "Fast, zero-dependency Rust CLI that trims shell output for AI coding agents"
  homepage "https://github.com/misbeliever/shell-trim"
  version "0.3.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/misbeliever/shell-trim/releases/download/v#{version}/trm-macos-arm64.tar.gz"
      sha256 "c42f871e0add2aedf02ea87b870476572a70ec9b8a49eca5fcfe80bbda14867d"
    end
    on_intel do
      url "https://github.com/misbeliever/shell-trim/releases/download/v#{version}/trm-macos-x86_64.tar.gz"
      sha256 "9d3dff80e3ade6a1dd350b378c0c6edf311092c44431102608869653f93b181a"
    end
  end

  on_linux do
    url "https://github.com/misbeliever/shell-trim/releases/download/v#{version}/trm-linux-x86_64.tar.gz"
    sha256 "ba5ca582ca4a2a9ca637602721064c550e5845be849fb6aa301ea4b0f2690a53"
  end

  depends_on "ripgrep"

  def install
    bin.install "trm"
  end

  test do
    assert_match "trm #{version}", shell_output("#{bin}/trm --version")
  end
end
