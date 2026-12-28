class Xolotl < Formula
  desc "LLM subscription proxy and AI gateway backed by OpenBao"
  homepage "https://github.com/wyrd-company/xolotl"
  url "https://github.com/wyrd-company/xolotl/releases/download/0.9.1/xolotl-0.9.1-aarch64-apple-darwin.tar.gz"
  sha256 "b2ac74dc3011f4ce977a9d3e4a4afdd0461aa3fb9764975acdf35fcd253cd36b"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm
  end

  on_linux do
    on_arm do
      url "https://github.com/wyrd-company/xolotl/releases/download/0.9.1/xolotl-0.9.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d622c70713eb392dc9899a1c4593dc918c66fae89176f5c781b7852a46f1c84c"
    end

    on_intel do
      url "https://github.com/wyrd-company/xolotl/releases/download/0.9.1/xolotl-0.9.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e46b5b673dc4ab2c6f666726d7cd46d6a3e93a4c76978a5809306acea2643c1e"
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
