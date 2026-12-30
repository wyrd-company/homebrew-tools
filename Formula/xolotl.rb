class Xolotl < Formula
  desc "LLM subscription proxy and AI gateway backed by OpenBao"
  homepage "https://github.com/wyrd-company/xolotl"
  url "https://github.com/wyrd-company/xolotl/releases/download/0.9.5/xolotl-0.9.5-aarch64-apple-darwin.tar.gz"
  sha256 "26dc6eb944a6ce96fe911bc94b8610ee0f59568dd852ea37d365dae2d38482a8"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm
  end

  on_linux do
    on_arm do
      url "https://github.com/wyrd-company/xolotl/releases/download/0.9.5/xolotl-0.9.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d806224042931b70361710424a9f6cc46617b8c0202696d0da5978f3d0b06574"
    end

    on_intel do
      url "https://github.com/wyrd-company/xolotl/releases/download/0.9.5/xolotl-0.9.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2ae0a9656a55d30498ea754fb2326007de407e0e69c60c27a572ab0c317d0917"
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
