class Toha < Formula
  desc "Generate projects and files from templates"
  homepage "https://github.com/wyrd-company/toha"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/wyrd-company/toha/releases/download/0.6.4/toha_0.6.4_macos_aarch64.tar.gz"
      sha256 "eb6c0322d6b8869f93b6d5f65498072d6676130fba2d5db793cda9edaf5dca82"
    end
    on_intel do
      url "https://github.com/wyrd-company/toha/releases/download/0.6.4/toha_0.6.4_macos_x86_64.tar.gz"
      sha256 "0cd25e55c1d7be361c974e48600f1142699c8f69553ae15fead65552483e318e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wyrd-company/toha/releases/download/0.6.4/toha_0.6.4_linux_aarch64.tar.gz"
      sha256 "f83cd9c641458ba09b882ff72f4775883255358048dac5e43d5bf668eaf11546"
    end
    on_intel do
      url "https://github.com/wyrd-company/toha/releases/download/0.6.4/toha_0.6.4_linux_x86_64.tar.gz"
      sha256 "b8da6e389a25577ebc3e01b58fd3a27404eee02f77f5cafaf283a04ad384be01"
    end
  end

  def install
    bin.install "toha"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/toha --version")
  end
end
