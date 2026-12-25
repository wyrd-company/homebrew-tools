class Xolotl < Formula
  desc "LLM subscription proxy and AI gateway backed by OpenBao"
  homepage "https://github.com/wyrd-company/xolotl"
  url "https://github.com/wyrd-company/xolotl/releases/download/0.9.0/xolotl-0.9.0-aarch64-apple-darwin.tar.gz"
  sha256 "9c29ed5e9934220582aebbd8b82f7fdc4e34d7f91a7dc2e6084d7822c345840b"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm
  end

  on_linux do
    on_arm do
      url "https://github.com/wyrd-company/xolotl/releases/download/0.9.0/xolotl-0.9.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "84b33729e27758ba8c1fdddc6c873251c225358b91b5df7efd4e68b5813ecaf6"
    end

    on_intel do
      url "https://github.com/wyrd-company/xolotl/releases/download/0.9.0/xolotl-0.9.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0bdb83476946d7391501f7094e99d88de3e7e9622366f9037ee84472c5ba1c57"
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
