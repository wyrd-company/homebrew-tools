class Xolotl < Formula
  desc "LLM subscription proxy and AI gateway backed by OpenBao"
  homepage "https://github.com/wyrd-company/xolotl"
  url "https://github.com/wyrd-company/xolotl/releases/download/0.9.4/xolotl-0.9.4-aarch64-apple-darwin.tar.gz"
  sha256 "9832fff465341e319fc11d4b97ffab8d0da027b804b1953670e8602d89c8457e"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm
  end

  on_linux do
    on_arm do
      url "https://github.com/wyrd-company/xolotl/releases/download/0.9.4/xolotl-0.9.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d33cffa07385eeeb08f14d9a7038abd9cb4e01e3cd18d27af436852716290108"
    end

    on_intel do
      url "https://github.com/wyrd-company/xolotl/releases/download/0.9.4/xolotl-0.9.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c911c3b5bfbc89334964207ea3dd4b72925afca71901144b247374cdd38fa3a1"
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
