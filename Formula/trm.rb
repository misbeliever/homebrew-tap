# Homebrew formula for `brew tap misbeliever/tap && brew install trm`
class Trm < Formula
  desc "Fast, zero-dependency Rust CLI that trims shell output for AI coding agents"
  homepage "https://github.com/misbeliever/shell-trim"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/misbeliever/shell-trim/releases/download/v#{version}/trm-macos-arm64.tar.gz"
      sha256 "5562ec82b43e6f1eae705f6ccc7235b2a5fc5efdc4803d031707463be34a05a7"
    end
    on_intel do
      url "https://github.com/misbeliever/shell-trim/releases/download/v#{version}/trm-macos-x86_64.tar.gz"
      sha256 "cc2b1168077bb706441750937cbc78bf214324f103f94d489c8a94b309cfd4ec"
    end
  end

  on_linux do
    url "https://github.com/misbeliever/shell-trim/releases/download/v#{version}/trm-linux-x86_64.tar.gz"
    sha256 "cadd921cf2b94e00fffbba7caa520e84ecdd5f1675e41f06dcda54a386c7877c"
  end

  depends_on "ripgrep"

  def install
    bin.install "trm"
  end

  def caveats
    <<~'EOS'
       _
      | |_ _ __ _ __ ___
      | __| '__| '_ ` _ \
      | |_| |  | | | | | |
       \__|_|  |_| |_| |_|  cut shell noise. keep the signal.

      Next steps:
        trm install    # install always-on rules for your AI coding agents
        trm doctor     # verify PATH, rules, config & telemetry
        trm ui         # open live savings dashboard
    EOS
  end

  test do
    assert_match "trm #{version}", shell_output("#{bin}/trm --version")
  end
end
