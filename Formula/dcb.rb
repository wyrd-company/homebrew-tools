# relationships:
#   references: [manifest]
class Dcb < Formula
  desc "Build and run development containers"
  homepage "https://github.com/wyrd-company/devcontainer-builder"
  license "MIT"
  on_macos do
    on_intel do
      url "https://github.com/wyrd-company/devcontainer-builder/releases/download/0.4.0/dcb_0.4.0_darwin_x86_64.tar.gz"
      sha256 "8c82e83db09ef2efaa611dc0e68eb7103aa67cfa13aa99b149594316a27d8419"
    end
    on_arm do
      url "https://github.com/wyrd-company/devcontainer-builder/releases/download/0.4.0/dcb_0.4.0_darwin_aarch64.tar.gz"
      sha256 "3ad7a58faef417b7904ba0c46c89798be734def8f2164820f5d81292d2541424"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/wyrd-company/devcontainer-builder/releases/download/0.4.0/dcb_0.4.0_linux_x86_64.tar.gz"
      sha256 "d28b55ed84336f7877f58df5e76891367071154d9d7988e7960058a71d9d1868"
    end
    on_arm do
      url "https://github.com/wyrd-company/devcontainer-builder/releases/download/0.4.0/dcb_0.4.0_linux_aarch64.tar.gz"
      sha256 "6e9ddb088713676ec2d026c9965688ae3b674c792b6968861def6d8e0a49bae6"
    end
  end
  def install
    bin.install "dcb"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/dcb version")
  end
end
