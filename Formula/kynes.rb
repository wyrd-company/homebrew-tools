class Kynes < Formula
  desc "Signed authority that operators grant to agents, who verify and delegate it"
  homepage "https://github.com/wyrd-company/kynes"
  url "https://github.com/wyrd-company/kynes/releases/download/0.1.0/kynes-0.1.0-aarch64-apple-darwin.tar.gz"
  sha256 "f0e1f9f2d8922e1c2546369b6bc5538cfdbdfa61dd9380e74310abf76282380e"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm
  end

  on_linux do
    on_arm do
      url "https://github.com/wyrd-company/kynes/releases/download/0.1.0/kynes-0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b3bcf7f0aff3131f063f92912a81a6cbaf4486f7fd036a9e37674ae6d902e906"
    end

    on_intel do
      url "https://github.com/wyrd-company/kynes/releases/download/0.1.0/kynes-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "350c0dd2244d9f6b1565af201fa014194602f103d752601cd5f728beb47e517c"
    end
  end

  def install
    bin.install "kynes"
    prefix.install_metafiles
  end

  test do
    assert_match "kynes #{version}", shell_output("#{bin}/kynes --version")
    assert_match "name: kynes", shell_output("#{bin}/kynes skill")
  end
end
