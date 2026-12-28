class Xolotl < Formula
  desc "LLM subscription proxy and AI gateway backed by OpenBao"
  homepage "https://github.com/wyrd-company/xolotl"
  url "https://github.com/wyrd-company/xolotl/releases/download/0.9.2/xolotl-0.9.2-aarch64-apple-darwin.tar.gz"
  sha256 "69ad7d6e56b2abd68eaf83aaf8e3c65d1690272accaef7141a86651cc89c3922"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm
  end

  on_linux do
    on_arm do
      url "https://github.com/wyrd-company/xolotl/releases/download/0.9.2/xolotl-0.9.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "53c4e8abfc9d3b675bb54004b65c5e5094184bd1ef22c1d9d5883e886a72bd31"
    end

    on_intel do
      url "https://github.com/wyrd-company/xolotl/releases/download/0.9.2/xolotl-0.9.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ea769ba384e81e8dd7363667b4efc8dd289b1c65a1d8c560e6d4b906bda077a0"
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
