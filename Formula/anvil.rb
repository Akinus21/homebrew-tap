class Anvil < Formula
  desc "Modular CLI tool runner with module registry"
  homepage "https://github.com/Akinus21/anvil"
  url "https://github.com/Akinus21/anvil/releases/download/v0.0.85/anvil-v0.0.85"
  version "0.0.85"
  sha256 "f453830a11bfee1145b2c553071313d507d28090f44387f37d1e1f3c26ba6841"
  license "MIT"

  bottle do
    root_url "https://github.com/Akinus21/anvil/releases/download/v0.0.85"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "740dd8b98b479a3711c1600a63be4c560017563be170241e79b98d85164cf36f"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "8ca8c511a2e08486aa89513f3f4177df89047e323b8220d947813ad842e8eed3"
  end

  def install
    bin.install "anvil"
  end

  def post_install
    (etc/"anvil").mkpath
    (var/"share/anvil/plugins").mkpath
    (HOMEBREW_PREFIX/"local/bin").mkpath
    ln_sf bin/"anvil", HOMEBREW_PREFIX/"local/bin/anvil"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/anvil --version")
  end
end
