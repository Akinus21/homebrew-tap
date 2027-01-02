class Temper < Formula
  desc "One updater for every install channel on Niello (bootc, Flatpak, Homebrew, distrobox)"
  homepage "https://github.com/Akinus21/temper"
  url "https://github.com/Akinus21/temper/releases/download/v0.0.1/temper"
  sha256 "5f4bad003c6883a4d27ad16e46ab8e40347a0e623139734f60542bdaa252a929"
  version "0.0.1"
  license "MIT"

  def install
    bin.install "temper"
  end

  test do
    assert_match "temper", shell_output("#{bin}/temper --version")
  end
end
