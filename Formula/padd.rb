class Padd < Formula
  desc "AI-assisted terminal: type # and plain English to get commands. Bring your own key"
  homepage "https://github.com/kandahk/padd"
  version "0.1.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kandahk/padd/releases/download/v0.1.7/padd-v0.1.7-aarch64-apple-darwin.tar.gz"
      sha256 "4ef1f39adbfef20731ba989506c1ce36354a4b27662151448fee1df07aab270b"
    end
    on_intel do
      url "https://github.com/kandahk/padd/releases/download/v0.1.7/padd-v0.1.7-x86_64-apple-darwin.tar.gz"
      sha256 "3b7d4cd294e6c7e479f3c0dada25184f18ccdb06b6da477e67df4fc7f2a940c3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kandahk/padd/releases/download/v0.1.7/padd-v0.1.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "346afb42a93c081d05adda7d2786ebbdba34f50294d3021b4d977d3b5862617c"
    end
    on_intel do
      url "https://github.com/kandahk/padd/releases/download/v0.1.7/padd-v0.1.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "16e7b47265c8fd9a97801c6609f1dc29dd1026e009f8f858857f00273303aa12"
    end
  end

  def install
    bin.install "padd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/padd --version")
  end
end
