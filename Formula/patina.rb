class Patina < Formula
  desc "File browser front end for Corten, the tag-based file system — tags are the folders"
  homepage "https://github.com/Akinus21/patina"
  version "0.0.11"
  url "https://github.com/Akinus21/patina/releases/download/v0.0.11/patina-linux-x86_64.tar.gz"
  sha256 "3522c95c3897d193f3348f16082a33d237d3d8c6dc7c755d8f983d6acdc6b2e7"

  def install
    bin.install "patina"
    (share/"applications").install "patina.desktop"
  end

  test do
    assert_predicate bin/"patina", :executable?
    assert_predicate share/"applications/patina.desktop", :exist?
  end
end
