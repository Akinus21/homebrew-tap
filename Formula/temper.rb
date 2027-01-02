class Temper < Formula
  desc "One updater for every install channel on Niello (bootc, Flatpak, Homebrew, distrobox)"
  homepage "https://github.com/Akinus21/temper"
  url "https://github.com/Akinus21/temper/releases/download/v0.0.3/temper"
  sha256 "bfe0dfa5576478eeec4f74a999dda681f1269a53e932c39393211e0a8d33cd77"
  version "0.0.3"
  license "MIT"

  def install
    bin.install "temper"
  end

  test do
    assert_match "temper", shell_output("#{bin}/temper --version")
  end
end
