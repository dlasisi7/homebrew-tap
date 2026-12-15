class Deployvouch < Formula
  desc "Checks that a deploy really happened, gates Terraform plans, signs a receipt"
  homepage "https://deployvouch.com"
  version "0.12.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.12.2/deployvouch_darwin_arm64.tar.gz"
      sha256 "aeed0b0366ba0f269b7b876f331d4e4e9b293ee57e21def08d3af0b967d640f6"
    end
    on_intel do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.12.2/deployvouch_darwin_amd64.tar.gz"
      sha256 "c9b773016a45b074facb87fa263fad91031e18ddf467291c3b88c4770e9de997"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.12.2/deployvouch_linux_arm64.tar.gz"
      sha256 "921c2df80744b12a755f490e967ef0066314e39615a800139b36deb718af0ab9"
    end
    on_intel do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.12.2/deployvouch_linux_amd64.tar.gz"
      sha256 "39fb2f060afd0f3d8c4a4750248310bdfd888d878ee08e840d94b6a9db84e3c5"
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
