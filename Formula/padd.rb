class Padd < Formula
  desc "AI-assisted terminal: type # and plain English to get commands. Bring your own key"
  homepage "https://github.com/kandahk/padd"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kandahk/padd/releases/download/v0.1.1/padd-v0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "57685abb2b565b65ab9bc2de317a36dc9abd99d260d007c911abfac1d7688174"
    end
    on_intel do
      url "https://github.com/kandahk/padd/releases/download/v0.1.1/padd-v0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "cca11c8dea3d03818dc03249dcd3df7e1bf1a2a4a40073a31b2c04f1c9921cd3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kandahk/padd/releases/download/v0.1.1/padd-v0.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ccb478661a40b6b283c50a58833bd79bc91d2fafc4378600d081381a809661ba"
    end
    on_intel do
      url "https://github.com/kandahk/padd/releases/download/v0.1.1/padd-v0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7380eb54bceaa917d54e9eed3d87cdb87926ce4ef3bdf04a1a9930707a264bf1"
    end
  end

  def install
    bin.install "padd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/padd --version")
  end
end
