class Patina < Formula
  desc "File browser front end for Corten, the tag-based file system — tags are the folders"
  homepage "https://github.com/Akinus21/patina"
  version "0.0.9"
  url "https://github.com/Akinus21/patina/releases/download/v0.0.9/patina-linux-x86_64.tar.gz"
  sha256 "b330ad17c55b818d8e2350ce23148d38ac63d4509cb6cd6bd1c9a62b825d1753"

  def install
    bin.install "patina"
    (share/"applications").install "patina.desktop"
  end

  test do
    assert_predicate bin/"patina", :executable?
    assert_predicate share/"applications/patina.desktop", :exist?
  end
end
