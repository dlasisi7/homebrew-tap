class Deployvouch < Formula
  desc "Checks that a deploy really happened, gates Terraform plans, signs a receipt"
  homepage "https://deployvouch.com"
  version "0.11.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.11.0/deployvouch_darwin_arm64.tar.gz"
      sha256 "d359d586d3c0bf38f314cf9e2fbaf36e27a13fb25c02b7ceb36a5f61dc02062c"
    end
    on_intel do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.11.0/deployvouch_darwin_amd64.tar.gz"
      sha256 "bfe5f7f41eb12dea56fc156f30d42c8078ebe35273282ba1fd1f039703b7ca52"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.11.0/deployvouch_linux_arm64.tar.gz"
      sha256 "378eead262a9ca0eff2111b3f8b0956e753fad49fddbddb7b475ad52ac8513a5"
    end
    on_intel do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.11.0/deployvouch_linux_amd64.tar.gz"
      sha256 "aa640251b26030bb45134cf816fb87e0b3aae8c65ba3315015cb8db9d3759cf2"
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
