class Deployvouch < Formula
  desc "Checks that a deploy really happened, gates Terraform plans, signs a receipt"
  homepage "https://deployvouch.com"
  version "0.7.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.7.0/deployvouch_darwin_arm64.tar.gz"
      sha256 "c8cc47809fb6a6da77bcc8d5b8a0582ae27ec9415f009163de4b0d8b57b6af76"
    end
    on_intel do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.7.0/deployvouch_darwin_amd64.tar.gz"
      sha256 "9b8818ad417712cbf0a868f8270f3e8975669799b2b753b5409a12149da3bf7f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.7.0/deployvouch_linux_arm64.tar.gz"
      sha256 "d3f870d60ce5d5bc4c09594a20c17368d3b2e5a1047978f0f8fb59cd534690e8"
    end
    on_intel do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.7.0/deployvouch_linux_amd64.tar.gz"
      sha256 "e2701bc812830df5f38ed9c31bfef48f2c5f6b1e6242700dfbe2766b182db14e"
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
