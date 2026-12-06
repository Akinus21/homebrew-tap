class Patina < Formula
  desc "File browser front end for Corten, the tag-based file system — tags are the folders"
  homepage "https://github.com/Akinus21/patina"
  version "0.0.12"
  url "https://github.com/Akinus21/patina/releases/download/v0.0.12/patina-linux-x86_64.tar.gz"
  sha256 "bd8fd74762a67c1b54fbf782022a47247f61627dc592b44f8d741d724dd9e131"

  def install
    bin.install "patina"
    (share/"applications").install "patina.desktop"
  end

  test do
    assert_predicate bin/"patina", :executable?
    assert_predicate share/"applications/patina.desktop", :exist?
  end
end
