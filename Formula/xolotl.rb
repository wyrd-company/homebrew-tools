class Xolotl < Formula
  desc "LLM subscription proxy and AI gateway backed by OpenBao"
  homepage "https://github.com/wyrd-company/xolotl"
  url "https://github.com/wyrd-company/xolotl/releases/download/0.8.4/xolotl-0.8.4-aarch64-apple-darwin.tar.gz"
  sha256 "1b20075a644aa36353951a0e6a0ea8620345ab93f3388817d45d9ba718bbd431"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm
  end

  on_linux do
    on_arm do
      url "https://github.com/wyrd-company/xolotl/releases/download/0.8.4/xolotl-0.8.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dcd5109646b2ac8c443c194888c8900eec1bc9d2db379b5d041b9f7b0f228eb3"
    end

    on_intel do
      url "https://github.com/wyrd-company/xolotl/releases/download/0.8.4/xolotl-0.8.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b068c5e7a32fc505de29735d7f814d6c946f9e4403e1b46abd843ba49343f1e7"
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
