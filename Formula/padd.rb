class Padd < Formula
  desc "AI-assisted terminal: type # and plain English to get commands. Bring your own key"
  homepage "https://github.com/kandahk/padd"
  version "0.1.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kandahk/padd/releases/download/v0.1.4/padd-v0.1.4-aarch64-apple-darwin.tar.gz"
      sha256 "753b0e2262c4dfa1cb59ee8d5fa6c814a961e938afe18ed4aa17d7e1e661c241"
    end
    on_intel do
      url "https://github.com/kandahk/padd/releases/download/v0.1.4/padd-v0.1.4-x86_64-apple-darwin.tar.gz"
      sha256 "1a4d8f4f3138292a7b5f5535125ecaec2baa2013bdf0005832b26c6a4d7840a7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kandahk/padd/releases/download/v0.1.4/padd-v0.1.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e0085c500f55012c311a00d531b1fbad330aca74b61b44ba48a717cef607a244"
    end
    on_intel do
      url "https://github.com/kandahk/padd/releases/download/v0.1.4/padd-v0.1.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4ecaa06137e58f2e492187583a30f788d6303f504d0fea7faf292183ec7f7181"
    end
  end

  def install
    bin.install "padd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/padd --version")
  end
end
