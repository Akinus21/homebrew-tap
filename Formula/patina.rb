class Patina < Formula
  desc "File browser front end for Corten, the tag-based file system — tags are the folders"
  homepage "https://github.com/Akinus21/patina"
  version "0.0.5"
  url "https://github.com/Akinus21/patina/releases/download/v0.0.5/patina-linux-x86_64.tar.gz"
  sha256 "930450b1d3812f565166919fb12fc6ed7e0f6c9476b14d14b8920fcb8f5622c1"

  def install
    bin.install "patina"
    (share/"applications").install "patina.desktop"
  end

  test do
    assert_predicate bin/"patina", :executable?
    assert_predicate share/"applications/patina.desktop", :exist?
  end
end
