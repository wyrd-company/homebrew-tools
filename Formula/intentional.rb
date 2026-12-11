class Intentional < Formula
  desc "Intent-driven polyglot release and versioning tool"
  homepage "https://github.com/wyrd-company/intentional-cli"
  url "https://github.com/wyrd-company/intentional-cli/releases/download/0.6.3/intentional-macos-arm64.tar.gz"
  version "0.6.3"
  sha256 "ad9ae8d361741119a6230e30f37f6c4628640895ce950e10c4994c32b376c149"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm
  end

  on_linux do
    on_arm do
      url "https://github.com/wyrd-company/intentional-cli/releases/download/0.6.3/intentional-linux-arm64.tar.gz"
      sha256 "2729ed2ede1cace65294180f45a64d5f1a49770c2d37302f855eb1a6d72281fd"
    end

    on_intel do
      url "https://github.com/wyrd-company/intentional-cli/releases/download/0.6.3/intentional-linux-x86_64.tar.gz"
      sha256 "52d5217eabdc2963bccdf80d54e4b939e21d8bf572eff4d29a7fcb180a9af48d"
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
