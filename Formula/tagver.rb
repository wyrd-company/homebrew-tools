class Tagver < Formula
  desc "Command-line tool for minimalistic versioning using Git tags"
  homepage "https://github.com/wyrd-company/tagver"
  url "https://github.com/wyrd-company/tagver/releases/download/0.1.8/tagver-macos-arm64.tar.gz"
  version "0.1.8"
  sha256 "49f631a51d7c0ad6e29169c9f7bfe2a1a37e9db34aa9a295dba4e6c432c1d181"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm
  end

  on_linux do
    on_arm do
      url "https://github.com/wyrd-company/tagver/releases/download/0.1.8/tagver-linux-arm64.tar.gz"
      sha256 "fbc10def8cc7b9de3248d6855c2228ac2b66a938f6f6c596b7828921927fbaba"
    end

    on_intel do
      url "https://github.com/wyrd-company/tagver/releases/download/0.1.8/tagver-linux-x86_64.tar.gz"
      sha256 "2c0aa5e835f2fc5f80d9fc1fe3b730d2ab9ec86142ed2a1a8c691da0e69e0417"
    end
  end

  def install
    bin.install "tagver"
    prefix.install_metafiles
  end

  test do
    assert_match "Calculate version numbers", shell_output("#{bin}/tagver --help")
  end
end
