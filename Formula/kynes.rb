class Kynes < Formula
  desc "Signed authority that operators grant to agents, who verify and delegate it"
  homepage "https://github.com/wyrd-company/kynes"
  url "https://github.com/wyrd-company/kynes/releases/download/0.3.0/kynes-0.3.0-aarch64-apple-darwin.tar.gz"
  sha256 "eb7b59d2777de80d8f1bab4b4993f9ebaeb9070d7db282936285f8a496d00a4b"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm
  end

  on_linux do
    on_arm do
      url "https://github.com/wyrd-company/kynes/releases/download/0.3.0/kynes-0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "16bc70e2faf879b13a00f9dff1789b0eff8840af53259ba5901d5a26ffe6ec16"
    end

    on_intel do
      url "https://github.com/wyrd-company/kynes/releases/download/0.3.0/kynes-0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "915450059ae0cfcd072aeddc92c43a2c551494204430fd5c53201d8deb0827ed"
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
