class Kynes < Formula
  desc "Signed authority that operators grant to agents, who verify and delegate it"
  homepage "https://github.com/wyrd-company/kynes"
  url "https://github.com/wyrd-company/kynes/releases/download/0.1.1/kynes-0.1.1-aarch64-apple-darwin.tar.gz"
  sha256 "0e954c3f3ae535a18c5c73b8483e9458b8c6caf28eb25b5576fe3389edfc38ef"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm
  end

  on_linux do
    on_arm do
      url "https://github.com/wyrd-company/kynes/releases/download/0.1.1/kynes-0.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "582651c5073a514f921867709bdb70f2c0e2fd774bd2163dba655210ee193ebd"
    end

    on_intel do
      url "https://github.com/wyrd-company/kynes/releases/download/0.1.1/kynes-0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f0c60dfc7a5e34f71cd9752c6f92b8e9945aea6fb279965fd755d63724698266"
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
