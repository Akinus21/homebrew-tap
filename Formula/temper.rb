class Temper < Formula
  desc "One updater for every install channel on Niello (bootc, Flatpak, Homebrew, distrobox)"
  homepage "https://github.com/Akinus21/temper"
  url "https://github.com/Akinus21/temper/releases/download/v0.0.4/temper"
  sha256 "c1ef44ed3f93de37e00255ba13e6a2b1304692999a21215975f4117e2af2efad"
  version "0.0.4"
  license "MIT"

  def install
    bin.install "temper"
  end

  test do
    assert_match "temper", shell_output("#{bin}/temper --version")
  end
end
