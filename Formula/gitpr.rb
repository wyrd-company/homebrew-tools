class Gitpr < Formula
  desc "Review local git worktree branches as lightweight PRs"
  homepage "https://github.com/wyrd-company/gitpr"

  on_macos do
    on_arm do
      url "https://github.com/wyrd-company/gitpr/releases/download/0.5.0/gitpr_0.5.0_darwin_arm64.tar.gz"
      sha256 "46381f16c63795a5a89696b26f3a1a05c2cdc43cc3c3d8a380a243ec1590cb44"
    end
    on_intel do
      url "https://github.com/wyrd-company/gitpr/releases/download/0.5.0/gitpr_0.5.0_darwin_x86_64.tar.gz"
      sha256 "874469412fe03393a89e2aae786b35ff622f752ccbd2352fc7f66f9ce68ed9e7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wyrd-company/gitpr/releases/download/0.5.0/gitpr_0.5.0_linux_arm64.tar.gz"
      sha256 "7ca9b19cb698f259af7442e23c87900acd04e2f66b53699525e9b50cdc579df1"
    end
    on_intel do
      url "https://github.com/wyrd-company/gitpr/releases/download/0.5.0/gitpr_0.5.0_linux_x86_64.tar.gz"
      sha256 "cb86a09eee16188c49a4907dca07b8274efbd009b2e60b163057fe7e00084fc1"
    end
  end

  def install
    bin.install "gitpr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gitpr --version")
  end
end
