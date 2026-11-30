class Intentional < Formula
  desc "Intent-driven polyglot release and versioning tool"
  homepage "https://github.com/wyrd-company/intentional"
  url "https://github.com/wyrd-company/intentional/releases/download/0.5.1/intentional-macos-arm64.tar.gz"
  sha256 "af052cb0d786d1fc5e8d3475d93846481a587a2706dd3750e72c8eb3b77ef4aa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm
  end

  on_linux do
    on_arm do
      url "https://github.com/wyrd-company/intentional/releases/download/0.5.1/intentional-linux-arm64.tar.gz"
      sha256 "e445b2d8a1dabe3b5172f4c9c914826c4b2c92ccabd3e8fc02f9d2a2dc978033"
    end

    on_intel do
      url "https://github.com/wyrd-company/intentional/releases/download/0.5.1/intentional-linux-x86_64.tar.gz"
      sha256 "b3334f08c692bb79c34e53bb7528666fa74726453723f5eed5b002f0118658d2"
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
