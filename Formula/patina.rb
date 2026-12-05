class Patina < Formula
  desc "File browser front end for Corten, the tag-based file system — tags are the folders"
  homepage "https://github.com/Akinus21/patina"
  version "0.0.4"
  url "https://github.com/Akinus21/patina/releases/download/v0.0.4/patina-linux-x86_64.tar.gz"
  sha256 "bfe0e56ab016730fa4832ed618f2757f5c623269c60cbd8ad336ab4c7e3f727f"

  def install
    bin.install "patina"
    (share/"applications").install "patina.desktop"
  end

  test do
    assert_predicate bin/"patina", :executable?
    assert_predicate share/"applications/patina.desktop", :exist?
  end
end
