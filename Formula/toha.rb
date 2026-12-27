class Toha < Formula
  desc "Generate projects and files from templates"
  homepage "https://github.com/wyrd-company/toha"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/wyrd-company/toha/releases/download/0.6.2/toha_0.6.2_macos_aarch64.tar.gz"
      sha256 "96448fa3324cbedac71b84568cdeb3b12faf56c6606752e8ec164a5dcbcde9fe"
    end
    on_intel do
      url "https://github.com/wyrd-company/toha/releases/download/0.6.2/toha_0.6.2_macos_x86_64.tar.gz"
      sha256 "0caddd85a1abdf627edd9880b9eaaf672af040a896987d76b35c257f35884a91"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wyrd-company/toha/releases/download/0.6.2/toha_0.6.2_linux_aarch64.tar.gz"
      sha256 "a135257cb6974c86ed1c895af6dc5cf599d601f2c729dc524d81139b0e7e134f"
    end
    on_intel do
      url "https://github.com/wyrd-company/toha/releases/download/0.6.2/toha_0.6.2_linux_x86_64.tar.gz"
      sha256 "c0be379e72f280ee750eb42a5a1e39c9349b6f09d43889c8e6ae98d8cf1bb978"
    end
  end

  def install
    bin.install "toha"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/toha --version")
  end
end
