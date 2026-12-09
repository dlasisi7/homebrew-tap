class Deployvouch < Formula
  desc "Checks that a deploy really happened, gates Terraform plans, signs a receipt"
  homepage "https://deployvouch.com"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.3.0/deployvouch_darwin_arm64.tar.gz"
      sha256 "f94eae02dcd792723d3d398b0ef4c445d187263c9b81c632a0a19f45c7deac79"
    end
    on_intel do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.3.0/deployvouch_darwin_amd64.tar.gz"
      sha256 "7353c9f4a082e76b7bc440f25ab69379b3b6d8ebf28ede299bd0df31d1a0041c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.3.0/deployvouch_linux_arm64.tar.gz"
      sha256 "f8fe77f4c956e59c86b45df170c330550d00a1900bf3cdbefb763f98f39d431b"
    end
    on_intel do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.3.0/deployvouch_linux_amd64.tar.gz"
      sha256 "98543a8c46fd5ee2a48b49b1e4ee49d7f1a6dc169e8d1f0e33f873eb0b84e9f0"
    end
  end

  def install
    bin.install "deployvouch"
  end

  test do
    assert_match "deployvouch", shell_output("#{bin}/deployvouch version")
  end
end
