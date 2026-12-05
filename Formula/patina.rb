class Patina < Formula
  desc "File browser front end for Corten, the tag-based file system — tags are the folders"
  homepage "https://github.com/Akinus21/patina"
  version "0.0.6"
  url "https://github.com/Akinus21/patina/releases/download/v0.0.6/patina-linux-x86_64.tar.gz"
  sha256 "85a7c6b83842c03e1f9ab0485ef5048074aebc38007fee9ac7556d3056a62d97"

  def install
    bin.install "patina"
    (share/"applications").install "patina.desktop"
  end

  test do
    assert_predicate bin/"patina", :executable?
    assert_predicate share/"applications/patina.desktop", :exist?
  end
end
