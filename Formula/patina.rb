class Patina < Formula
  desc "File browser front end for Corten, the tag-based file system — tags are the folders"
  homepage "https://github.com/Akinus21/patina"
  version "0.0.1"
  url "https://github.com/Akinus21/patina/releases/download/v0.0.1/patina-linux-x86_64.tar.gz"
  sha256 "5ba76adf5377a0aed2e6bc26a5dc6145bd172e5310182df6e7f654a7bd7e0a76"

  def install
    bin.install "patina"
    (share/"applications").install "patina.desktop"
  end

  test do
    assert_predicate bin/"patina", :executable?
    assert_predicate share/"applications/patina.desktop", :exist?
  end
end
