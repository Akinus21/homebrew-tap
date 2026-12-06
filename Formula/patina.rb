class Patina < Formula
  desc "File browser front end for Corten, the tag-based file system — tags are the folders"
  homepage "https://github.com/Akinus21/patina"
  version "0.0.8"
  url "https://github.com/Akinus21/patina/releases/download/v0.0.8/patina-linux-x86_64.tar.gz"
  sha256 "797bdd510293f43ac0d934715fb199427762f5f738a18af3e575a91a1de05ce6"

  def install
    bin.install "patina"
    (share/"applications").install "patina.desktop"
  end

  test do
    assert_predicate bin/"patina", :executable?
    assert_predicate share/"applications/patina.desktop", :exist?
  end
end
