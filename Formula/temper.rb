class Temper < Formula
  desc "One updater for every install channel on Niello (bootc, Flatpak, Homebrew, distrobox)"
  homepage "https://github.com/Akinus21/temper"
  url "https://github.com/Akinus21/temper/releases/download/v0.0.2/temper"
  sha256 "4ca75e0876f8aff9d72dfeb748984b8d6531ffb9ecaa808c0bbbfc485ef02d26"
  version "0.0.2"
  license "MIT"

  def install
    bin.install "temper"
  end

  test do
    assert_match "temper", shell_output("#{bin}/temper --version")
  end
end
