class Xolotl < Formula
  desc "LLM subscription proxy and AI gateway backed by OpenBao"
  homepage "https://github.com/wyrd-company/xolotl"
  url "https://github.com/wyrd-company/xolotl/releases/download/0.9.3/xolotl-0.9.3-aarch64-apple-darwin.tar.gz"
  sha256 "f9af88b4363e1d3feec856fed3241a123882d0463a9125b98568677b2c7c72f7"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm
  end

  on_linux do
    on_arm do
      url "https://github.com/wyrd-company/xolotl/releases/download/0.9.3/xolotl-0.9.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b306e3a6f6a13a5817053afe4d61df190ab0f3dd1801d39ee84ae4be53aadd4a"
    end

    on_intel do
      url "https://github.com/wyrd-company/xolotl/releases/download/0.9.3/xolotl-0.9.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2eee0306773d65b38ab87f08f3fe51b66511da746cfbdf1f8f7508827c31ca1b"
    end
  end

  def install
    bin.install "xolotl"
    prefix.install_metafiles
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xolotl --version")
  end
end
