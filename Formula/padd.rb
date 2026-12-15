class Padd < Formula
  desc "AI-assisted terminal: type # and plain English to get commands. Bring your own key"
  homepage "https://github.com/kandahk/padd"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kandahk/padd/releases/download/v0.1.0/padd-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "54f91eab6d35c0fd440126068e2f5e94628606356bbe98e67a62fd0ed44dba03"
    end
    on_intel do
      url "https://github.com/kandahk/padd/releases/download/v0.1.0/padd-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "6bcbdf51a27394fb7eae46614c5bad6896dceec6adc9cd4789d789d7546e7fb1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kandahk/padd/releases/download/v0.1.0/padd-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c3b2f5b9c48b7a74136a86f388183e6d1680a2cea9263d7be2c2b0b137778d4b"
    end
    on_intel do
      url "https://github.com/kandahk/padd/releases/download/v0.1.0/padd-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b9106680e7fd21300e06b832ec745b6f876b284b0c86243be59dac388fb03980"
    end
  end

  def install
    bin.install "padd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/padd --version")
  end
end
