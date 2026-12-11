class Deployvouch < Formula
  desc "Checks that a deploy really happened, gates Terraform plans, signs a receipt"
  homepage "https://deployvouch.com"
  version "0.9.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.9.0/deployvouch_darwin_arm64.tar.gz"
      sha256 "864e10dff8a3d9c30e0891945b0e82a3a2aed784a23f711fd32c12cf6fc59af4"
    end
    on_intel do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.9.0/deployvouch_darwin_amd64.tar.gz"
      sha256 "a207356698e18121625f584a608a7d8b4cf2314e1bdefdb6f3b2270e32fd34a9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.9.0/deployvouch_linux_arm64.tar.gz"
      sha256 "ba23ea644ad429227e690385a9030a02af8eeec7c3472766378aff094840956e"
    end
    on_intel do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.9.0/deployvouch_linux_amd64.tar.gz"
      sha256 "84b47ffab3681afe54e1224db0bdca3368d52d9c9d83603adeb3801e209da1c5"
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
