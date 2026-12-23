class Xolotl < Formula
  desc "LLM subscription proxy and AI gateway backed by OpenBao"
  homepage "https://github.com/wyrd-company/xolotl"
  url "https://github.com/wyrd-company/xolotl/releases/download/0.8.2/xolotl-0.8.2-aarch64-apple-darwin.tar.gz"
  sha256 "ff075dd9f7afd27105450b98d3767d8c74b3041bc95752fbadb0add655db7bb5"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm
  end

  on_linux do
    on_arm do
      url "https://github.com/wyrd-company/xolotl/releases/download/0.8.2/xolotl-0.8.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "aaf7cf06b57d641611e070ec3c687ada14b8b60c01c6c6a04e2cb5d818c79d0b"
    end

    on_intel do
      url "https://github.com/wyrd-company/xolotl/releases/download/0.8.2/xolotl-0.8.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "310556333b8a7c41c7416bc93d3bbe5abf8f6b28a14f177057135c016dd6c62a"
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
