class Xolotl < Formula
  desc "LLM subscription proxy and AI gateway backed by OpenBao"
  homepage "https://github.com/wyrd-company/xolotl"
  url "https://github.com/wyrd-company/xolotl/releases/download/0.9.7/xolotl-0.9.7-aarch64-apple-darwin.tar.gz"
  sha256 "204348ad88b730663c39754912923902c11741bb89aa514e4ff5fef6803b3cff"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm
  end

  on_linux do
    on_arm do
      url "https://github.com/wyrd-company/xolotl/releases/download/0.9.7/xolotl-0.9.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fc90334a56687d71c6eae47781f1acd085246c2aace6d2609c895e8b6ac3a735"
    end

    on_intel do
      url "https://github.com/wyrd-company/xolotl/releases/download/0.9.7/xolotl-0.9.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "15557cc763836799dd8b0f50d2e83cbae63998a34277ff3267a3454e4d23b714"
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
