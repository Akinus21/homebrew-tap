class Patina < Formula
  desc "File browser front end for Corten, the tag-based file system — tags are the folders"
  homepage "https://github.com/Akinus21/patina"
  version "0.0.7"
  url "https://github.com/Akinus21/patina/releases/download/v0.0.7/patina-linux-x86_64.tar.gz"
  sha256 "2c388f28441b6dbe52ab5bfc31ec15405436fb7f5f1431e27db0f3c6114f19f0"

  def install
    bin.install "patina"
    (share/"applications").install "patina.desktop"
  end

  test do
    assert_predicate bin/"patina", :executable?
    assert_predicate share/"applications/patina.desktop", :exist?
  end
end
