class Intentional < Formula
  desc "Intent-driven polyglot release and versioning tool"
  homepage "https://github.com/wyrd-company/intentional-cli"
  url "https://github.com/wyrd-company/intentional-cli/releases/download/0.6.6/intentional-macos-arm64.tar.gz"
  sha256 "926f5423e1193d44258dfb39eea04203cbb6ab3503e285e976a5c972e3f0b4b1"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm
  end

  on_linux do
    on_arm do
      url "https://github.com/wyrd-company/intentional-cli/releases/download/0.6.6/intentional-linux-arm64.tar.gz"
      sha256 "fabf07f9fb30e78cf11da0d0a80f7aa5abb16f66c427c4d7300db08ea5639b48"
    end

    on_intel do
      url "https://github.com/wyrd-company/intentional-cli/releases/download/0.6.6/intentional-linux-x86_64.tar.gz"
      sha256 "ded5df6d6edb7713d6e8f839e89c4ba08cedef48dd737c74ba7d7b2e97162724"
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
