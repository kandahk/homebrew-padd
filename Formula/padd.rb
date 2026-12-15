class Padd < Formula
  desc "AI-assisted terminal: type # and plain English to get commands. Bring your own key"
  homepage "https://github.com/kandahk/padd"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kandahk/padd/releases/download/v0.1.2/padd-v0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "c891fea1e8c0711b10573c07786c64d985a9cb6393a74202f2854721fb1fe163"
    end
    on_intel do
      url "https://github.com/kandahk/padd/releases/download/v0.1.2/padd-v0.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "1e65a281a2d532f80931e1a3634487ef43947d697f49c9a3d95b7922cbbd3065"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kandahk/padd/releases/download/v0.1.2/padd-v0.1.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1e4486ef3dfcbf086660dfd44fa5679bf11f071b1eef370ac8feccfcee03ac47"
    end
    on_intel do
      url "https://github.com/kandahk/padd/releases/download/v0.1.2/padd-v0.1.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d28b17b693ff6a7709bf9177d0109ffced6f735a0916f52af0e15078e0fb89b0"
    end
  end

  def install
    bin.install "padd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/padd --version")
  end
end
