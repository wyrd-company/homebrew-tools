class Deck < Formula
  desc "Discord conversations for agents through a secret-holding service"
  homepage "https://github.com/wyrd-company/deck"
  version "0.1.4"
  license "Apache-2.0"
  on_macos do
    on_arm do
      url "https://github.com/wyrd-company/deck/releases/download/0.1.4/deck_0.1.4_darwin_aarch64.tar.gz"
      sha256 "0f70217e52d8afbc16e25786ec5b3f93524fd3c513436e2f620bd97d5d5af949"
    end
    on_intel do
      url "https://github.com/wyrd-company/deck/releases/download/0.1.4/deck_0.1.4_darwin_x86_64.tar.gz"
      sha256 "913fefd69a1633183b3d8f213fbe838c88fd1debf5bad4ea8094b5be4647dbbd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/wyrd-company/deck/releases/download/0.1.4/deck_0.1.4_linux_aarch64.tar.gz"
      sha256 "bbfe2d8f9472e51c59614760bbfff879baf0970fed036ba6f3789c12faf28e7c"
    end
    on_intel do
      url "https://github.com/wyrd-company/deck/releases/download/0.1.4/deck_0.1.4_linux_x86_64.tar.gz"
      sha256 "6342d88f87c9cd8348210a977b3ad4912a833944c068ee15f8f41f0653fe072d"
    end
  end
  def install
    bin.install "deck"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/deck --version")
  end
end
