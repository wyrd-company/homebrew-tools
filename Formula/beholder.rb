class Beholder < Formula
  desc "Structural code index: symbols, complexity, and change-scoped risk"
  homepage "https://github.com/wyrd-company/beholder"
  url "https://github.com/wyrd-company/beholder/releases/download/0.2.3/beholder-macos-arm64.tar.gz"
  version "0.2.3"
  sha256 "b0714fa5c33eee5ae5338c3b0467874a43d25b10134bc2cc298a12e9f0c65aa6"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm
  end

  on_linux do
    on_arm do
      url "https://github.com/wyrd-company/beholder/releases/download/0.2.3/beholder-linux-arm64.tar.gz"
      sha256 "10507c5199f4c42172e586eec0b2d40eef124037c2363a070ae818d794c4992f"
    end

    on_intel do
      url "https://github.com/wyrd-company/beholder/releases/download/0.2.3/beholder-linux-x86_64.tar.gz"
      sha256 "0cede3169fc1263dd9079b6f5af0daa31039cf972b21b6a11905d1dc596647d2"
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
