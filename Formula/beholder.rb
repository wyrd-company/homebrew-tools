class Beholder < Formula
  desc "Structural code index: symbols, complexity, and change-scoped risk"
  homepage "https://github.com/wyrd-company/beholder"
  url "https://github.com/wyrd-company/beholder/releases/download/0.2.1/beholder-macos-arm64.tar.gz"
  version "0.2.1"
  sha256 "41b4c56769274bf050005dde9916fba295478edc28a2a433cccb2082d8ce2c82"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm
  end

  on_linux do
    on_arm do
      url "https://github.com/wyrd-company/beholder/releases/download/0.2.1/beholder-linux-arm64.tar.gz"
      sha256 "3c47751e2ea5ef375a2dbca158d34b2a9674f3fd36c72991dd058d369dbabe81"
    end

    on_intel do
      url "https://github.com/wyrd-company/beholder/releases/download/0.2.1/beholder-linux-x86_64.tar.gz"
      sha256 "ea7e354a46a009638b1ac556e311cbd4cf23f213471bd7143abf898140623636"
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
