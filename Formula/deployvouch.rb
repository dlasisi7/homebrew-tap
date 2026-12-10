class Deployvouch < Formula
  desc "Checks that a deploy really happened, gates Terraform plans, signs a receipt"
  homepage "https://deployvouch.com"
  version "0.8.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.8.1/deployvouch_darwin_arm64.tar.gz"
      sha256 "10cd3dbf5f7f234de9f573704d8dd330a40e0fd8c108d033c29ec0125bdce4e2"
    end
    on_intel do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.8.1/deployvouch_darwin_amd64.tar.gz"
      sha256 "4cc8377ad146f720a0dd79c55b589eba7e29a9bfdf569695b79b55ab04548f2c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.8.1/deployvouch_linux_arm64.tar.gz"
      sha256 "1c78acbf1e49642f77652dd1f9967e8b9b68a59263479df6f897db69e970ca0c"
    end
    on_intel do
      url "https://github.com/dlasisi7/deployvouch/releases/download/v0.8.1/deployvouch_linux_amd64.tar.gz"
      sha256 "6046830bf1dc6d521712ca28bc04ec62c2a5fa60f77c16776a1dd4ff7a086890"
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
