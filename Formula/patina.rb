class Patina < Formula
  desc "File browser front end for Corten, the tag-based file system — tags are the folders"
  homepage "https://github.com/Akinus21/patina"
  version "0.0.13"
  url "https://github.com/Akinus21/patina/releases/download/v0.0.13/patina-linux-x86_64.tar.gz"
  sha256 "df98467e60cfa3709bbce7eed871ffacd84a51b83bdb93a11e4e2930b9dae694"

  def install
    bin.install "patina"
    (share/"applications").install "patina.desktop"
  end

  test do
    assert_predicate bin/"patina", :executable?
    assert_predicate share/"applications/patina.desktop", :exist?
  end
end
