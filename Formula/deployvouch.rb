class Deployvouch < Formula
  desc "Checks that a deploy really happened, gates Terraform plans, signs a receipt"
  homepage "https://deployvouch.com"
  version "0.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.5.0/deployvouch_darwin_arm64.tar.gz"
      sha256 "76d8a0383ba0b900fad3a64d40910c8d229124edf2949c5ce5c689abc7279793"
    end
    on_intel do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.5.0/deployvouch_darwin_amd64.tar.gz"
      sha256 "efadd3fdd119a7b8725922c56d47e986a4ebb86ea1487fa567c9b813afb82d80"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.5.0/deployvouch_linux_arm64.tar.gz"
      sha256 "d748f2cf99c5ec6518f2569ef5fee3771ee8158c6ba885e1fbebc83712bcb7bd"
    end
    on_intel do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.5.0/deployvouch_linux_amd64.tar.gz"
      sha256 "be25e6890fd121df6b2576567a1ebbaeee80925707435a4de3d7dc276be38293"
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
