class Deployvouch < Formula
  desc "Checks that a deploy really happened, gates Terraform plans, signs a receipt"
  homepage "https://deployvouch.com"
  version "0.8.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.8.0/deployvouch_darwin_arm64.tar.gz"
      sha256 "e2d2461a5f236e13be24773005dc21bb8adba66ffec63ddff2286a4ce9d8fa49"
    end
    on_intel do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.8.0/deployvouch_darwin_amd64.tar.gz"
      sha256 "f643b68b4a35e429515f12b74c95cfe85509c1d23a666b08fe63759a506b88c7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.8.0/deployvouch_linux_arm64.tar.gz"
      sha256 "b7e417b6a8d3e19d808dc17e9f893a6e09c1c405cc8d39e39845902b535e4497"
    end
    on_intel do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.8.0/deployvouch_linux_amd64.tar.gz"
      sha256 "6c850e11a4ad4c17c111015a530162d44584bcf4a5a2dc4c9d05e68c0df15461"
    end
  end

  def install
    bin.install "deployvouch", "dv"
  end

  test do
    assert_match "deployvouch", shell_output("#{bin}/deployvouch version")
    assert_match "deployvouch", shell_output("#{bin}/dv version")
  end
end
