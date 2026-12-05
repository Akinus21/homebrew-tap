class Patina < Formula
  desc "File browser front end for Corten, the tag-based file system — tags are the folders"
  homepage "https://github.com/Akinus21/patina"
  version "0.0.2"
  url "https://github.com/Akinus21/patina/releases/download/v0.0.2/patina-linux-x86_64.tar.gz"
  sha256 "e349df2e5d332d68cf00315f85e52cabaacb08839ac0361b2e2afabab0af798b"

  def install
    bin.install "patina"
    (share/"applications").install "patina.desktop"
  end

  test do
    assert_predicate bin/"patina", :executable?
    assert_predicate share/"applications/patina.desktop", :exist?
  end
end
