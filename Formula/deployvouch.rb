class Deployvouch < Formula
  desc "Checks that a deploy really happened, gates Terraform plans, signs a receipt"
  homepage "https://deployvouch.com"
  version "0.12.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.12.1/deployvouch_darwin_arm64.tar.gz"
      sha256 "32cbde4b4d574c7a9b28937b29268407b02de1ef1fefa0fb97bb3f88368e736c"
    end
    on_intel do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.12.1/deployvouch_darwin_amd64.tar.gz"
      sha256 "93aa5f69897f9650c44fe2a99379a1b1fdf268d560b92aa3028e23fc2c9d896f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.12.1/deployvouch_linux_arm64.tar.gz"
      sha256 "ab5c4a6b2e4bb9ea2f5ac1869a3d714c6823b109b4b9c8978ca34e896b55df53"
    end
    on_intel do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.12.1/deployvouch_linux_amd64.tar.gz"
      sha256 "2ec4f44e52865acf091de549bd2f2716d30cc52fbdb9de78b7a744a0e2cd0e64"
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
