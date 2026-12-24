class Intentional < Formula
  desc "Intent-driven polyglot release and versioning tool"
  homepage "https://github.com/wyrd-company/intentional-cli"
  url "https://github.com/wyrd-company/intentional-cli/releases/download/0.6.7/intentional-macos-arm64.tar.gz"
  sha256 "a6cf63de4c72be297411fbbd2a05f8dd6e8572902b4ba4f207cce3eb66f71d3c"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm
  end

  on_linux do
    on_arm do
      url "https://github.com/wyrd-company/intentional-cli/releases/download/0.6.7/intentional-linux-arm64.tar.gz"
      sha256 "0be17d73731907874c0174ab058e3fb631f9540732643e375b0b2d6cb31c5370"
    end

    on_intel do
      url "https://github.com/wyrd-company/intentional-cli/releases/download/0.6.7/intentional-linux-x86_64.tar.gz"
      sha256 "54883c65d0ba1f951712b2650f38767a0637b388d04dd064527dfaf97af99b43"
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
