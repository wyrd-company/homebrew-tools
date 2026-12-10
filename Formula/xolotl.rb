class Xolotl < Formula
  desc "LLM subscription proxy and AI gateway backed by OpenBao"
  homepage "https://github.com/wyrd-company/xolotl"
  version "0.8.0"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm

    url "https://github.com/wyrd-company/xolotl/releases/download/0.8.0/xolotl-0.8.0-aarch64-apple-darwin.tar.gz"
    sha256 "4ea9ce986060b611301d90f0ca59088e821128d18d7a295a8f4823b3bc505a2b"
  end

  on_linux do
    on_arm do
      url "https://github.com/wyrd-company/xolotl/releases/download/0.8.0/xolotl-0.8.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5444b3a40d3cbbd65511d5f60c70e8cf79b8b4a19f9b94842fbbafcbe196dd8b"
    end

    on_intel do
      url "https://github.com/wyrd-company/xolotl/releases/download/0.8.0/xolotl-0.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d1c1ada8909bb0e21854f74efcbc4e1560883d538257e22468f03250908586a2"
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
