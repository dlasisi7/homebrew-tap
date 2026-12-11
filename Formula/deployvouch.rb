class Deployvouch < Formula
  desc "Checks that a deploy really happened, gates Terraform plans, signs a receipt"
  homepage "https://deployvouch.com"
  version "0.8.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.8.2/deployvouch_darwin_arm64.tar.gz"
      sha256 "4ac2789d625b909bdc3ffd4d75c6f2fd7f621998af44bc2d82265c648ef5ad10"
    end
    on_intel do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.8.2/deployvouch_darwin_amd64.tar.gz"
      sha256 "4fa41807d93466d368ea5c9269a1cdede7a37933dcf0dcaf35db699dbb846350"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.8.2/deployvouch_linux_arm64.tar.gz"
      sha256 "81d27a77b80a370e52a7a11e8af04f7f9493992b3a93797e5e9b8c09de5b8060"
    end
    on_intel do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.8.2/deployvouch_linux_amd64.tar.gz"
      sha256 "776180a517a5399f602842712a521ffcaf26f5b5779f22873dc60acbc68e5330"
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
