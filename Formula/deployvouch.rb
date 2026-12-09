class Deployvouch < Formula
  desc "Checks that a deploy really happened, gates Terraform plans, signs a receipt"
  homepage "https://deployvouch.com"
  version "0.3.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.3.1/deployvouch_darwin_arm64.tar.gz"
      sha256 "dc09b3f3764d09aa288cd390db865a6c8b59aff4b07ab041a3c262ec30527ad8"
    end
    on_intel do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.3.1/deployvouch_darwin_amd64.tar.gz"
      sha256 "0ecb855f704fd6234fcff3234f02db19b2c62c64c3b4d422947ee882996ceed5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.3.1/deployvouch_linux_arm64.tar.gz"
      sha256 "0b995a1ea8f998b7ad739185e616a0671ac06450ccbb98ce5db78f477fe81bec"
    end
    on_intel do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.3.1/deployvouch_linux_amd64.tar.gz"
      sha256 "2a26134a7f56ea4ed5f7278f51a0de278c93d11b28f619bbf242a39a26b4fc54"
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
