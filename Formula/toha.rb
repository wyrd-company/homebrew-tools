class Toha < Formula
  desc "Generate projects and files from templates"
  homepage "https://github.com/wyrd-company/toha"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/wyrd-company/toha/releases/download/0.6.1/toha_0.6.1_macos_aarch64.tar.gz"
      sha256 "12acf9e729dd183ff8ffb8bc0a80df43a19e052ca3f45ec1e6c555fa8c571251"
    end
    on_intel do
      url "https://github.com/wyrd-company/toha/releases/download/0.6.1/toha_0.6.1_macos_x86_64.tar.gz"
      sha256 "6a0c8a114b05724f2ec212433e3274694bf3f90a60961b56e8f3a6918c31ca10"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wyrd-company/toha/releases/download/0.6.1/toha_0.6.1_linux_aarch64.tar.gz"
      sha256 "4ae67cab0d0555b53547cb14f4105558b9ef92f857c62add11f4b581ac925bb5"
    end
    on_intel do
      url "https://github.com/wyrd-company/toha/releases/download/0.6.1/toha_0.6.1_linux_x86_64.tar.gz"
      sha256 "5c2076a08bbb1165d03d9f1319131538e969b0115a5652d568305b85c30d61b8"
    end
  end

  def install
    bin.install "toha"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/toha --version")
  end
end
