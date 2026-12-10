class Deployvouch < Formula
  desc "Checks that a deploy really happened, gates Terraform plans, signs a receipt"
  homepage "https://deployvouch.com"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.4.0/deployvouch_darwin_arm64.tar.gz"
      sha256 "a6c1eea3762021483ff327c1a0afbe5f5c9d59155cdedd4db3192adedd1b1872"
    end
    on_intel do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.4.0/deployvouch_darwin_amd64.tar.gz"
      sha256 "1badf74be026217087b49c78286c4de9931b386e847631ab913c69cdf1f21976"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.4.0/deployvouch_linux_arm64.tar.gz"
      sha256 "808bb60a119891c336baf6b936220138d0cf0a80928c3cdb147b743bc77bd964"
    end
    on_intel do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.4.0/deployvouch_linux_amd64.tar.gz"
      sha256 "d92aabdf2147bcbca9c939b2d42ca52077e0ab10ffb9b547b02318746b65d91e"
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
