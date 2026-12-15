class Deployvouch < Formula
  desc "Checks that a deploy really happened, gates Terraform plans, signs a receipt"
  homepage "https://deployvouch.com"
  version "0.12.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.12.0/deployvouch_darwin_arm64.tar.gz"
      sha256 "e7eeb7446b4da6c3d3e248d124aed3b76756eb09283dd6208c2372e56c090474"
    end
    on_intel do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.12.0/deployvouch_darwin_amd64.tar.gz"
      sha256 "ac8c0c2cc2803dd2b53b992b038f66274b4327546d73d9c15e5e3a9c092249db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.12.0/deployvouch_linux_arm64.tar.gz"
      sha256 "423029cbfb35435a54b5d3cc03cdebbe43bb9697497672a8194ea0786e0b1b6c"
    end
    on_intel do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.12.0/deployvouch_linux_amd64.tar.gz"
      sha256 "c113813c98a81792a575343feb67adf6f67605039d7cd39ee7b1a75f9c1a6fcc"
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
