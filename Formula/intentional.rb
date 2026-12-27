class Intentional < Formula
  desc "Intent-driven polyglot release and versioning tool"
  homepage "https://github.com/wyrd-company/intentional-cli"
  url "https://github.com/wyrd-company/intentional-cli/releases/download/0.6.8/intentional-macos-arm64.tar.gz"
  sha256 "cce13cb0bae0ac4cbe56318ca85b16de711051501e83267f54dc6dab1c6b7e89"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm
  end

  on_linux do
    on_arm do
      url "https://github.com/wyrd-company/intentional-cli/releases/download/0.6.8/intentional-linux-arm64.tar.gz"
      sha256 "4bf264ec8812d86965801d19160e13de40ad185a95ab58abbee75b80d9daef07"
    end

    on_intel do
      url "https://github.com/wyrd-company/intentional-cli/releases/download/0.6.8/intentional-linux-x86_64.tar.gz"
      sha256 "a3620691ca6b647456661df0f590d3ea21f49c57868618f495a34fa423018347"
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
