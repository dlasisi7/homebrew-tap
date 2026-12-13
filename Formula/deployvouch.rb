class Deployvouch < Formula
  desc "Checks that a deploy really happened, gates Terraform plans, signs a receipt"
  homepage "https://deployvouch.com"
  version "0.9.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.9.2/deployvouch_darwin_arm64.tar.gz"
      sha256 "8dd5dbe122695118897a56d38aa351bd1c1462851ffa27a65bfa75081d87f198"
    end
    on_intel do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.9.2/deployvouch_darwin_amd64.tar.gz"
      sha256 "395cf45306cda9ed1474d549b55a9e19c0df31363e64176258d78e38dfdb7ff7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.9.2/deployvouch_linux_arm64.tar.gz"
      sha256 "240c70ca3f3ebea48cc2e3894731718c45f13425163cc302b88d2e886bab3a6e"
    end
    on_intel do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.9.2/deployvouch_linux_amd64.tar.gz"
      sha256 "f397264ca12c8babe4e38eff90229088a739c9a4afe57ea0435f980c4fbba500"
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
