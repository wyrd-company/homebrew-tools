class Beholder < Formula
  desc "Structural code index: symbols, complexity, and change-scoped risk"
  homepage "https://github.com/wyrd-company/beholder"
  url "https://github.com/wyrd-company/beholder/releases/download/0.2.2/beholder-macos-arm64.tar.gz"
  version "0.2.2"
  sha256 "950fe8aafcd5ee7856a6689d8e90b9e413314d2246e699ab641582a721808a15"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm
  end

  on_linux do
    on_arm do
      url "https://github.com/wyrd-company/beholder/releases/download/0.2.2/beholder-linux-arm64.tar.gz"
      sha256 "ac030678b7d8a954e550e98e21f2e70501f3ebdcff7c1c10286ea6007972ae13"
    end

    on_intel do
      url "https://github.com/wyrd-company/beholder/releases/download/0.2.2/beholder-linux-x86_64.tar.gz"
      sha256 "f8012cde3c00d977a5703a4e3d09c9a3729455cdd5574c2202d2c13df8f2cd00"
    end
  end

  def install
    bin.install "beholder"
    prefix.install_metafiles
  end

  test do
    assert_match "structural code index", shell_output("#{bin}/beholder --help")
  end
end
