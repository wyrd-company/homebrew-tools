class Intentional < Formula
  desc "Intent-driven polyglot release and versioning tool"
  homepage "https://github.com/wyrd-company/intentional"
  url "https://github.com/wyrd-company/intentional/releases/download/0.6.1/intentional-macos-arm64.tar.gz"
  version "0.6.1"
  sha256 "4263fc33b0eaebbf75142e66f462a9b7ba63acad849728a82afb92ec9a2fcc06"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm
  end

  on_linux do
    on_arm do
      url "https://github.com/wyrd-company/intentional/releases/download/0.6.1/intentional-linux-arm64.tar.gz"
      sha256 "2121a202e68693c097c13a9acaf9e9e200e029079128099d4e09efa90c0b7a60"
    end

    on_intel do
      url "https://github.com/wyrd-company/intentional/releases/download/0.6.1/intentional-linux-x86_64.tar.gz"
      sha256 "ead02e794b0c51558ec6df920abba436d457b155b3639cbb8501910a7ed6b30c"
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
