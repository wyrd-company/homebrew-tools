class Beholder < Formula
  desc "Structural code index: symbols, complexity, and change-scoped risk"
  homepage "https://github.com/wyrd-company/beholder"
  url "https://github.com/wyrd-company/beholder/releases/download/0.2.0/beholder-macos-arm64.tar.gz"
  version "0.2.0"
  sha256 "c3672cf984d137235df3e7534ec07932f5c50f5e9823c04c306077807503fb45"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm
  end

  on_linux do
    on_arm do
      url "https://github.com/wyrd-company/beholder/releases/download/0.2.0/beholder-linux-arm64.tar.gz"
      sha256 "12c92192a0cf8ecc38220f8aa795dbe744bb11afab52695aed95e7d083d77ac6"
    end

    on_intel do
      url "https://github.com/wyrd-company/beholder/releases/download/0.2.0/beholder-linux-x86_64.tar.gz"
      sha256 "ceb7d2bb1588b1f6f4c6d750fb6228f15eb25e7ddea28093d061a8982927145d"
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
