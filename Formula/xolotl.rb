class Xolotl < Formula
  desc "LLM subscription proxy and AI gateway backed by OpenBao"
  homepage "https://github.com/wyrd-company/xolotl"
  url "https://github.com/wyrd-company/xolotl/releases/download/0.9.6/xolotl-0.9.6-aarch64-apple-darwin.tar.gz"
  sha256 "10de9fb227652ebe3b0d9f5004d46bdb04d28792828e6a9a13a068f74994355a"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm
  end

  on_linux do
    on_arm do
      url "https://github.com/wyrd-company/xolotl/releases/download/0.9.6/xolotl-0.9.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0ed762000a83d8f19e024378b33b8c33973f335f393690d5bab723b840315830"
    end

    on_intel do
      url "https://github.com/wyrd-company/xolotl/releases/download/0.9.6/xolotl-0.9.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "17c1e3c400949537bdfc2645ac0695ffae7ff60e808f97541991dd2f42acf4a3"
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
