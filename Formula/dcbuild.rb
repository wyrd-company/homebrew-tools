# relationships:
#   references: [manifest]
class Dcbuild < Formula
  desc "Build and run development containers"
  homepage "https://github.com/wyrd-company/devcontainer-builder"
  license "MIT"
  on_macos do
    on_intel do
      url "https://github.com/wyrd-company/devcontainer-builder/releases/download/0.5.0/dcbuild_0.5.0_darwin_x86_64.tar.gz"
      sha256 "871f566f40be9ef20ede3bbc30c52b4496c18fa3c7935f4ed5ea8e0e684b76af"
    end
    on_arm do
      url "https://github.com/wyrd-company/devcontainer-builder/releases/download/0.5.0/dcbuild_0.5.0_darwin_aarch64.tar.gz"
      sha256 "853a7e3ad26f04f6839d118ce349ed927f0f85a1f639ec08f01c1df890c8b119"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/wyrd-company/devcontainer-builder/releases/download/0.5.0/dcbuild_0.5.0_linux_x86_64.tar.gz"
      sha256 "1449f11050aaa310e152434170367e7caf351bf6f532beb7224c13c38acbadb5"
    end
    on_arm do
      url "https://github.com/wyrd-company/devcontainer-builder/releases/download/0.5.0/dcbuild_0.5.0_linux_aarch64.tar.gz"
      sha256 "04b2cee8c935c68022072e756a1fa9ef3b73d0fe636144766b4161198e9cfb3a"
    end
  end
  def install
    bin.install "dcbuild"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/dcbuild version")
  end
end
