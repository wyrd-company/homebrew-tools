class Xolotl < Formula
  desc "LLM subscription proxy and AI gateway backed by OpenBao"
  homepage "https://github.com/wyrd-company/xolotl"
  version "0.8.1"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm

    url "https://github.com/wyrd-company/xolotl/releases/download/0.8.1/xolotl-0.8.1-aarch64-apple-darwin.tar.gz"
    sha256 "a30661763ca5f88f9606daa2cf8bf41f9969627c6875a047adfe4eafa14ac161"
  end

  on_linux do
    on_arm do
      url "https://github.com/wyrd-company/xolotl/releases/download/0.8.1/xolotl-0.8.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4147be5af9b93d44b1c47144ee326bebdb047a0351453690bfff5ed6f7b42971"
    end

    on_intel do
      url "https://github.com/wyrd-company/xolotl/releases/download/0.8.1/xolotl-0.8.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2eee2fe7100e518cc124155be7c8cc31dd19656b6f436ac179137c5bbce9a590"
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
