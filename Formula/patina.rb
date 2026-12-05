class Patina < Formula
  desc "File browser front end for Corten, the tag-based file system — tags are the folders"
  homepage "https://github.com/Akinus21/patina"
  version "0.0.3"
  url "https://github.com/Akinus21/patina/releases/download/v0.0.3/patina-linux-x86_64.tar.gz"
  sha256 "c0e726698f53946109190c4c83c834a3c5de80351c89df4b6e861ccb9667d4c8"

  def install
    bin.install "patina"
    (share/"applications").install "patina.desktop"
  end

  test do
    assert_predicate bin/"patina", :executable?
    assert_predicate share/"applications/patina.desktop", :exist?
  end
end
