class VaultKeyring < Formula
  desc "Linux keyring that keeps its entries in OpenBao or HashiCorp Vault"
  homepage "https://wyrd.foo/tools/vault-keyring"
  url "https://github.com/wyrd-company/vault-keyring/releases/download/0.1.0/vault-keyring-0.1.0-x86_64-unknown-linux-musl.tar.gz"
  sha256 "4648d1025375b2ecd16bd42f3e6a32d73cdf19e3a84fb10c39bce815c77806d6"
  license "Apache-2.0"

  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/wyrd-company/vault-keyring/releases/download/0.1.0/vault-keyring-0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7f3fa31761e6ca0f8250eeb7903fa3d6697ac00a4eeede78a324c2874618c39c"
    end
  end

  def install
    bin.install "vault-keyring"
    prefix.install_metafiles
  end

  def caveats
    <<~EOS
      Write ~/.config/vault-keyring/config.yml, then make vault-keyring the
      keyring of your session bus:
        vault-keyring register
    EOS
  end

  test do
    assert_match "vault-keyring #{version}", shell_output("#{bin}/vault-keyring --version")
    (testpath/"config.yml").write <<~YAML
      vault: { address: "http://localhost:8200", auth: { mode: none } }
      private: { mount: kv, path: keyrings/test }
    YAML
    assert_match "is valid", shell_output("#{bin}/vault-keyring config validate --config #{testpath}/config.yml")
  end
end
