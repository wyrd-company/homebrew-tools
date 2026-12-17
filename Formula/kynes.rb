class Kynes < Formula
  desc "Signed authority that operators grant to agents, who verify and delegate it"
  homepage "https://github.com/wyrd-company/kynes"
  url "https://github.com/wyrd-company/kynes/releases/download/0.1.2/kynes-0.1.2-aarch64-apple-darwin.tar.gz"
  sha256 "1f30e5118e3588fb0c1c6543acba09986671a42a7ffb4a58a9990fea22aeacc3"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm
  end

  on_linux do
    on_arm do
      url "https://github.com/wyrd-company/kynes/releases/download/0.1.2/kynes-0.1.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f5e01af69f458d1f3c8afc8394d8a7ed95ca8f73e8ad06f8184974068cef30c3"
    end

    on_intel do
      url "https://github.com/wyrd-company/kynes/releases/download/0.1.2/kynes-0.1.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9f9303109a70e3460146a6839f9a7bb80588bae0205a15afcb924173bc172fea"
    end
  end

  def install
    bin.install "kynes"
    prefix.install_metafiles
  end

  test do
    assert_match "kynes #{version}", shell_output("#{bin}/kynes --version")
    assert_match "name: kynes", shell_output("#{bin}/kynes skill")
  end
end
