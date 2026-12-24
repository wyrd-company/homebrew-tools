class Kynes < Formula
  desc "Signed authority that operators grant to agents, who verify and delegate it"
  homepage "https://github.com/wyrd-company/kynes"
  url "https://github.com/wyrd-company/kynes/releases/download/0.1.4/kynes-0.1.4-aarch64-apple-darwin.tar.gz"
  sha256 "f14b53edee36104b694e4dbe05187d7a127d9d94314247573eddcd9a0ec4f265"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm
  end

  on_linux do
    on_arm do
      url "https://github.com/wyrd-company/kynes/releases/download/0.1.4/kynes-0.1.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "48eab973ce67ee5355bf9626ba51c89f8a4df18924f3a72d0ef9df28b33a5257"
    end

    on_intel do
      url "https://github.com/wyrd-company/kynes/releases/download/0.1.4/kynes-0.1.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "19b69d6c150d794f327168c9d1aa4ce0864406f50801a273bd1eb5f4aa927e60"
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
