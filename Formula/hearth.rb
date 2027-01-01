class Hearth < Formula
  desc "Console-style launcher for Niello Handheld"
  homepage "https://github.com/Akinus21/Hearth"
  version "0.0.2"
  url "https://github.com/Akinus21/Hearth/releases/download/v0.0.2/hearth-v0.0.2.x86_64_linux.tar.gz"
  sha256 "6c2d0818fae22a7cceb4c665d3dc4d2035a6c3ac5201f10475d069d6304b7bf7"
  license "MIT"

  depends_on "gtk4"

  def install
    # Homebrew strips the tarball's single root directory
    # (hearth-v<version>/) when unpacking, so the payload
    # sits at the top of the build dir.
    bin.install "hearth" => "hearth"
    (share/"applications").install "share/applications/org.blueak.hearth.desktop"
    (share/"icons/hicolor/scalable/apps").install "share/icons/hicolor/scalable/apps/hearth.svg"
  end

  test do
    assert_predicate bin/"hearth", :exist?
    assert_predicate bin/"hearth", :executable?
  end
end
