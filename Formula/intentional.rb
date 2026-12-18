class Intentional < Formula
  desc "Intent-driven polyglot release and versioning tool"
  homepage "https://github.com/wyrd-company/intentional-cli"
  url "https://github.com/wyrd-company/intentional-cli/releases/download/0.6.4/intentional-macos-arm64.tar.gz"
  sha256 "850a20d2b9e3927ff53d337d0cebd0f5c88387848a2f6825e1df961be0f114ab"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm
  end

  on_linux do
    on_arm do
      url "https://github.com/wyrd-company/intentional-cli/releases/download/0.6.4/intentional-linux-arm64.tar.gz"
      sha256 "bea883bc08fc7ad5d1779e5d2732f9fdc559698721807ae0c6bd69d9617ff714"
    end

    on_intel do
      url "https://github.com/wyrd-company/intentional-cli/releases/download/0.6.4/intentional-linux-x86_64.tar.gz"
      sha256 "57c16c5b892d795950cb8d01e76e564dc9cb23150f27d877569ad186e9fea048"
    end
  end

  def install
    bin.install "intentional"
    prefix.install_metafiles
  end

  test do
    assert_match "Intent-driven", shell_output("#{bin}/intentional --help")
  end
end
