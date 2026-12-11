class Deployvouch < Formula
  desc "Checks that a deploy really happened, gates Terraform plans, signs a receipt"
  homepage "https://deployvouch.com"
  version "0.9.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.9.1/deployvouch_darwin_arm64.tar.gz"
      sha256 "03618bcdbb1127df92cc93548a80e2e6b4f518d788333eb5fc63d06f4be2c624"
    end
    on_intel do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.9.1/deployvouch_darwin_amd64.tar.gz"
      sha256 "2eca9bff5ef30944dcda60e814a96b1ed43eb9c812a61b6324bc9594a5d408d1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.9.1/deployvouch_linux_arm64.tar.gz"
      sha256 "c3f884f630666c9fa0f6916939b885794dc2828cdde8972540ebfed8b52e4d73"
    end
    on_intel do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.9.1/deployvouch_linux_amd64.tar.gz"
      sha256 "f7e1feafd1a0ff3693761403e76929cb04996538027089d2ec13cb5ece5b86ab"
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
