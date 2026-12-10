class Deployvouch < Formula
  desc "Checks that a deploy really happened, gates Terraform plans, signs a receipt"
  homepage "https://deployvouch.com"
  version "0.6.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.6.0/deployvouch_darwin_arm64.tar.gz"
      sha256 "81f97b72cf68545b73c5e0f0952d11284f7ccc6c77ddfc7a4e123dd8c355ab09"
    end
    on_intel do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.6.0/deployvouch_darwin_amd64.tar.gz"
      sha256 "cf5e72f51e4064c8766421195a54a052b0c4979b4b2a5f6c1a4307f8b80ba195"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.6.0/deployvouch_linux_arm64.tar.gz"
      sha256 "de54c626d93a696e12e848c4f137a0bf7df3635f1f8c055f91ae2af2f50a8398"
    end
    on_intel do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.6.0/deployvouch_linux_amd64.tar.gz"
      sha256 "fd8b9c4add0cc9601688d495e54a43fc56b51e583091604b247b754bf593fb3d"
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
