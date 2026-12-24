class Xolotl < Formula
  desc "LLM subscription proxy and AI gateway backed by OpenBao"
  homepage "https://github.com/wyrd-company/xolotl"
  url "https://github.com/wyrd-company/xolotl/releases/download/0.8.3/xolotl-0.8.3-aarch64-apple-darwin.tar.gz"
  sha256 "a55810f2150b11041f61187fb7d0afbf95eda7b58463b2c6f507a277c73faca6"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm
  end

  on_linux do
    on_arm do
      url "https://github.com/wyrd-company/xolotl/releases/download/0.8.3/xolotl-0.8.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ed63a681009784aae1d189ce532dae1140060dd8f0817b1ef69569a7853c354f"
    end

    on_intel do
      url "https://github.com/wyrd-company/xolotl/releases/download/0.8.3/xolotl-0.8.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "de4ddc46daf12abaaf6150b58645c98df59ff398d28c8b21fa43149a0fd26707"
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
