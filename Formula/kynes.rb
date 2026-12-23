class Kynes < Formula
  desc "Signed authority that operators grant to agents, who verify and delegate it"
  homepage "https://github.com/wyrd-company/kynes"
  url "https://github.com/wyrd-company/kynes/releases/download/0.1.3/kynes-0.1.3-aarch64-apple-darwin.tar.gz"
  sha256 "79f7731a8ac369b4c232ef8621de15f303e76ee248a3d923c830f182f612587c"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm
  end

  on_linux do
    on_arm do
      url "https://github.com/wyrd-company/kynes/releases/download/0.1.3/kynes-0.1.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "072d9a527897d5ffcb9eee9a3c9e8d135f44c3847d106bcd0017c41f62ed85af"
    end

    on_intel do
      url "https://github.com/wyrd-company/kynes/releases/download/0.1.3/kynes-0.1.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4d24cbe81c70088e32ca520b8014e18429f726165aa90bf9aeca7e19f69159d3"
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
