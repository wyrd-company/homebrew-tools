class Intentional < Formula
  desc "Intent-driven polyglot release and versioning tool"
  homepage "https://github.com/wyrd-company/intentional-cli"
  url "https://github.com/wyrd-company/intentional-cli/releases/download/0.6.5/intentional-macos-arm64.tar.gz"
  sha256 "5d4ca9243399d3f8148f0d6695b3d0004027e3f492479acf692b857e5e865450"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm
  end

  on_linux do
    on_arm do
      url "https://github.com/wyrd-company/intentional-cli/releases/download/0.6.5/intentional-linux-arm64.tar.gz"
      sha256 "2d31e3a185b19bab6ed3d21d0a849fac69bfa42a488cf7d1ff9088901596aefe"
    end

    on_intel do
      url "https://github.com/wyrd-company/intentional-cli/releases/download/0.6.5/intentional-linux-x86_64.tar.gz"
      sha256 "8e413a7ed9bca125b564b15622e87320a234b71c8d6cda5a9bc65823ec921001"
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
