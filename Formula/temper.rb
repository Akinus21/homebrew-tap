class Temper < Formula
  desc "One updater for every install channel on Niello (bootc, Flatpak, Homebrew, distrobox)"
  homepage "https://github.com/Akinus21/temper"
  url "https://github.com/Akinus21/temper/releases/download/v0.0.1/temper"
  sha256 "0019dfc4b32d63c1392aa264aed2253c1e0c2fb09216f8e2cc269bbfb8bb49b5"
  version "0.0.1"
  license "MIT"

  def install
    bin.install "temper"
  end

  test do
    assert_match "temper", shell_output("#{bin}/temper --version")
  end
end
