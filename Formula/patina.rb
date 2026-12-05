class Patina < Formula
  desc "File browser front end for Corten, the tag-based file system — tags are the folders"
  homepage "https://github.com/Akinus21/patina"
  version "0.0.0"
  url "https://github.com/Akinus21/patina/releases/download/v0.0.0/patina-linux-x86_64.tar.gz"
  sha256 "37ed3faecb1b692492fbe8efc684acffd4ea364e3396ce4e4d3cd4e20d274a2f"

  def install
    bin.install "patina"
    (share/"applications").install "patina.desktop"
  end

  test do
    assert_predicate bin/"patina", :executable?
    assert_predicate share/"applications/patina.desktop", :exist?
  end
end
