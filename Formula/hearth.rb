class Hearth < Formula
  desc "Console-style launcher for Niello Handheld"
  homepage "https://github.com/Akinus21/Hearth"
  version "0.0.1"
  url "https://github.com/Akinus21/Hearth/releases/download/v0.0.1/hearth-v0.0.1.x86_64_linux.tar.gz"
  sha256 "e31ac062ddef668ae49c04a0b2d6f291ac3e9860d0cde4e677e11e07e36b8143"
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
