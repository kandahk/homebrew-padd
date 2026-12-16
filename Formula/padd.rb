class Padd < Formula
  desc "AI-assisted terminal: type # and plain English to get commands. Bring your own key"
  homepage "https://github.com/kandahk/padd"
  version "0.1.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kandahk/padd/releases/download/v0.1.6/padd-v0.1.6-aarch64-apple-darwin.tar.gz"
      sha256 "eb6ab93add1b1a4901493d62910bdd81e830c5705848009ab6e160ed3f924db0"
    end
    on_intel do
      url "https://github.com/kandahk/padd/releases/download/v0.1.6/padd-v0.1.6-x86_64-apple-darwin.tar.gz"
      sha256 "d3f05123b682c8a28d2e9839ad8ff839368f215569e0ac01bcbe8988e08da291"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kandahk/padd/releases/download/v0.1.6/padd-v0.1.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8fffcb8512df55ca6ea50baacc0d256490a2c10a032c1004d622b39aa9f25778"
    end
    on_intel do
      url "https://github.com/kandahk/padd/releases/download/v0.1.6/padd-v0.1.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8659edaf33f5fb1ba2d3ae55c779078f763d44aec4229850bb0b578e2419bc64"
    end
  end

  def install
    bin.install "padd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/padd --version")
  end
end
