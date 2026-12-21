class Toha < Formula
  desc "Generate projects and files from templates"
  homepage "https://github.com/wyrd-company/toha"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/wyrd-company/toha/releases/download/0.6.0/toha_0.6.0_macos_aarch64.tar.gz"
      sha256 "3c08cf3bc84d8b4de8c91cb451cbf5ef2cb5a5ae3004460dd15826c4839149ef"
    end
    on_intel do
      url "https://github.com/wyrd-company/toha/releases/download/0.6.0/toha_0.6.0_macos_x86_64.tar.gz"
      sha256 "2d2400a1f852071dee4d916c274771096a149ab250fb6589d90b7ed5aefebc52"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wyrd-company/toha/releases/download/0.6.0/toha_0.6.0_linux_aarch64.tar.gz"
      sha256 "dfd4550d9d72ac107bebb97fdb31ff7a5354b99d1f609cddeaeb3714b3adcbca"
    end
    on_intel do
      url "https://github.com/wyrd-company/toha/releases/download/0.6.0/toha_0.6.0_linux_x86_64.tar.gz"
      sha256 "5ef963abbc042d3ac06a602b178a575ef8bf80fb4c0295bd1493b8564d98d1ee"
    end
  end

  def install
    bin.install "toha"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/toha --version")
  end
end
