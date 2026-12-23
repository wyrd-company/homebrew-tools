class Gitpr < Formula
  desc "Review local git worktree branches as lightweight PRs"
  homepage "https://github.com/wyrd-company/gitpr"

  on_macos do
    on_arm do
      url "https://github.com/wyrd-company/gitpr/releases/download/0.5.1/gitpr_0.5.1_darwin_arm64.tar.gz"
      sha256 "ee2ed7e6d50a6e0e580d89dac86bc7fb4e19375029745634f1723b097dee507d"
    end
    on_intel do
      url "https://github.com/wyrd-company/gitpr/releases/download/0.5.1/gitpr_0.5.1_darwin_x86_64.tar.gz"
      sha256 "d5993dc849007e00019890a2778e7f718e68ea0b6ac791b96fe5a4b03ec668d8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wyrd-company/gitpr/releases/download/0.5.1/gitpr_0.5.1_linux_arm64.tar.gz"
      sha256 "33912d1b3b0ffd6cab282b55abc48cec8d76d92c3c36d29723073512d07fcad5"
    end
    on_intel do
      url "https://github.com/wyrd-company/gitpr/releases/download/0.5.1/gitpr_0.5.1_linux_x86_64.tar.gz"
      sha256 "fa0c06ea855a3182dcf71d2cca4aa17de92a2b94a5b8385af9e624ffebb99787"
    end
  end

  def install
    bin.install "gitpr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gitpr --version")
  end
end
