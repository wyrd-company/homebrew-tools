class SeekCli < Formula
  desc "Agent-friendly CLI for web search, deep research, and scraping"
  homepage "https://github.com/wyrd-company/seek-cli"

  on_macos do
    on_arm do
      url "https://github.com/wyrd-company/seek-cli/releases/download/0.4.1/seek-macos-arm64.tar.gz"
      sha256 "0a44f5f5caf1d449060c9c7f538e45c3f658a3f7e0146dc9babd351edef9e933"
    end

    on_intel do
      url "https://github.com/wyrd-company/seek-cli/releases/download/0.4.1/seek-macos-x86_64.tar.gz"
      sha256 "84f84d4b6b991642da94087d34382629eb72abacecb7b3b288863e1467d53071"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wyrd-company/seek-cli/releases/download/0.4.1/seek-linux-arm64.tar.gz"
      sha256 "ba3eb243efd754b79339e7ae0de87a464c0b32cde80452812b5208e3b5a50c44"
    end

    on_intel do
      url "https://github.com/wyrd-company/seek-cli/releases/download/0.4.1/seek-linux-x86_64.tar.gz"
      sha256 "5348449124be395f0dbce40a258f6764275fe08622948458e824d4801548252a"
    end
  end

  def install
    bin.install "seek"
    prefix.install_metafiles
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/seek --version")
  end
end
