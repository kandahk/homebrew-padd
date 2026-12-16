class Padd < Formula
  desc "AI-assisted terminal: type # and plain English to get commands. Bring your own key"
  homepage "https://github.com/kandahk/padd"
  version "0.1.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kandahk/padd/releases/download/v0.1.5/padd-v0.1.5-aarch64-apple-darwin.tar.gz"
      sha256 "1ef77afc38777db5381d1bd4a9badb8564026c1594a010174f54201d4f897689"
    end
    on_intel do
      url "https://github.com/kandahk/padd/releases/download/v0.1.5/padd-v0.1.5-x86_64-apple-darwin.tar.gz"
      sha256 "d80657f3fce97ae9ae7bbc16b079cff5b463d7280b055231b78aa1f2f2ba0fd3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kandahk/padd/releases/download/v0.1.5/padd-v0.1.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "195d99d0b8db3aff1cc9ef4f43c14f2d76c879d920c508b13a1da6acc322fc11"
    end
    on_intel do
      url "https://github.com/kandahk/padd/releases/download/v0.1.5/padd-v0.1.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7bce27c3d30b54617f864de7f76952ce2076d85fafa90d1c3a973cc00db6c96c"
    end
  end

  def install
    bin.install "padd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/padd --version")
  end
end
