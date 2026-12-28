class Kynes < Formula
  desc "Signed authority that operators grant to agents, who verify and delegate it"
  homepage "https://github.com/wyrd-company/kynes"
  url "https://github.com/wyrd-company/kynes/releases/download/0.2.0/kynes-0.2.0-aarch64-apple-darwin.tar.gz"
  sha256 "89f2a653a39e8b29954052394a46cb7d8b0e69d511617ae42327681508c158d4"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm
  end

  on_linux do
    on_arm do
      url "https://github.com/wyrd-company/kynes/releases/download/0.2.0/kynes-0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e0a2554d93366094122892802619a9622081153d642ddd7196d6fe89c7298790"
    end

    on_intel do
      url "https://github.com/wyrd-company/kynes/releases/download/0.2.0/kynes-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fc1cd8728efa57e05d95d4c465e6ea1f985727adfc8d9871f1f4aadc2d826b7a"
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
