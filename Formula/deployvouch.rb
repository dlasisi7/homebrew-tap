class Deployvouch < Formula
  desc "Checks that a deploy really happened, gates Terraform plans, signs a receipt"
  homepage "https://deployvouch.com"
  version "0.10.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.10.0/deployvouch_darwin_arm64.tar.gz"
      sha256 "4c795ae3160866644bbd2a8845e2cc1f0b06a15105f2554009d10aa5b8dca447"
    end
    on_intel do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.10.0/deployvouch_darwin_amd64.tar.gz"
      sha256 "6f7c939021988b17d733b1e4bc3ebc015ca4a4467bc2797af4783772a909e41b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.10.0/deployvouch_linux_arm64.tar.gz"
      sha256 "e44cd92b73f619ead4af44f66b3aff093e4453680f6f914c302c752dca83a6b2"
    end
    on_intel do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.10.0/deployvouch_linux_amd64.tar.gz"
      sha256 "ac805c0a200d9180ed5e3fe9f00cf2ff517c156ffa8b08e05e2b368a9fca40ac"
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
