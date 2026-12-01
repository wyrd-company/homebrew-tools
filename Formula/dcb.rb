# relationships:
#   references: [manifest]
class Dcb < Formula
  desc "Build and run development containers"
  homepage "https://github.com/wyrd-company/devcontainer-builder"
  version "0.3.1"
  license "MIT"
  on_macos do
    on_intel do
      url "https://github.com/wyrd-company/devcontainer-builder/releases/download/0.3.1/dcb_0.3.1_darwin_x86_64.tar.gz"
      sha256 "9cfc72a43fd54956d05163e87293ee7250845bf89dcdf6b1f622853dee92f653"
    end
    on_arm do
      url "https://github.com/wyrd-company/devcontainer-builder/releases/download/0.3.1/dcb_0.3.1_darwin_aarch64.tar.gz"
      sha256 "584f94625a7c833e49677b20c8c1fd3035b148bd6ffe556a05b78a71a1632456"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/wyrd-company/devcontainer-builder/releases/download/0.3.1/dcb_0.3.1_linux_x86_64.tar.gz"
      sha256 "93a239fb40c22cadf694cb37138aa81453b04bec2b8afec8ddceee8c24fb835c"
    end
    on_arm do
      url "https://github.com/wyrd-company/devcontainer-builder/releases/download/0.3.1/dcb_0.3.1_linux_aarch64.tar.gz"
      sha256 "b0803673ed5bb955c0c59ecdbe4c3b6a468f4d83d75fe6849aba5337f0bf5dc2"
    end
  end
  def install
    bin.install "dcb"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/dcb version")
  end
end
