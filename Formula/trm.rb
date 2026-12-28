# Homebrew formula for `brew tap misbeliever/tap && brew install trm`
class Trm < Formula
  desc "Fast, zero-dependency Rust CLI that trims shell output for AI coding agents"
  homepage "https://github.com/misbeliever/shell-trim"
  version "0.3.43"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/misbeliever/shell-trim/releases/download/v#{version}/trm-macos-arm64.tar.gz"
      sha256 "5bd38957dd59c18e01c50f36723638e0354ea03f35d7b6aeaa63d4c1579e40d6"
    end
    on_intel do
      url "https://github.com/misbeliever/shell-trim/releases/download/v#{version}/trm-macos-x86_64.tar.gz"
      sha256 "0859287e75153e2742b1d649a41b7786995f6f65fc984eafadb948a9c6eac422"
    end
  end

  on_linux do
    url "https://github.com/misbeliever/shell-trim/releases/download/v#{version}/trm-linux-x86_64.tar.gz"
    sha256 "4a3a6de2b45f6e0fc11eb444b557bb43a0c07db6c2c1008f38a27d1f92456742"
  end

  depends_on "ripgrep"

  def install
    bin.install "trm"
  end

  test do
    assert_match "trm #{version}", shell_output("#{bin}/trm --version")
  end
end
