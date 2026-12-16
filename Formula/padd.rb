class Padd < Formula
  desc "AI-assisted terminal: type # and plain English to get commands. Bring your own key"
  homepage "https://github.com/kandahk/padd"
  version "0.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kandahk/padd/releases/download/v0.1.3/padd-v0.1.3-aarch64-apple-darwin.tar.gz"
      sha256 "f81caa5fe07a5400baa920b860493f4f4b0b09ea2c044aebc7387fb992344cec"
    end
    on_intel do
      url "https://github.com/kandahk/padd/releases/download/v0.1.3/padd-v0.1.3-x86_64-apple-darwin.tar.gz"
      sha256 "f21786460b6f143d4b5ec313fe98cbd718c832863d5c36fa224d12cf49041a2c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kandahk/padd/releases/download/v0.1.3/padd-v0.1.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e8df10b802e46ce31d7ade130e9484cc04e0e2effa324c1660360b46637991a3"
    end
    on_intel do
      url "https://github.com/kandahk/padd/releases/download/v0.1.3/padd-v0.1.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2347de9bb057a59094838064b2ab3631ce0d78e2e05e17d0188a0d67c472158c"
    end
  end

  def install
    bin.install "padd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/padd --version")
  end
end
