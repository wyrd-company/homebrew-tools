class Toha < Formula
  desc "Generate projects and files from templates"
  homepage "https://github.com/wyrd-company/toha"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/wyrd-company/toha/releases/download/0.6.3/toha_0.6.3_macos_aarch64.tar.gz"
      sha256 "7891a868f6d395a5062e471b5c8e8092b6b0c54d87bf8949327e1edcb01b0e8c"
    end
    on_intel do
      url "https://github.com/wyrd-company/toha/releases/download/0.6.3/toha_0.6.3_macos_x86_64.tar.gz"
      sha256 "b5a6f5c38b2b548250c303f08c4256a81109fcba98c0d302ddfa37fb2041c99a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wyrd-company/toha/releases/download/0.6.3/toha_0.6.3_linux_aarch64.tar.gz"
      sha256 "d90cfddbafafb1b4cc55e8060143d92e84d27773b2efee7850ad93988e0bf548"
    end
    on_intel do
      url "https://github.com/wyrd-company/toha/releases/download/0.6.3/toha_0.6.3_linux_x86_64.tar.gz"
      sha256 "5a6a34bd72b95770359400f740a8fb79ecf5aa4ccdaf6f5df40f0fe2baef2347"
    end
  end

  def install
    bin.install "toha"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/toha --version")
  end
end
