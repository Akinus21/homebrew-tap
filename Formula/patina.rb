class Patina < Formula
  desc "File browser front end for Corten, the tag-based file system — tags are the folders"
  homepage "https://github.com/Akinus21/patina"
  version "0.0.10"
  url "https://github.com/Akinus21/patina/releases/download/v0.0.10/patina-linux-x86_64.tar.gz"
  sha256 "c46e4862c0f3f128915e695dec3397d20b32bb1bfa8570d4f647a1d08b0153ec"

  def install
    bin.install "patina"
    (share/"applications").install "patina.desktop"
  end

  test do
    assert_predicate bin/"patina", :executable?
    assert_predicate share/"applications/patina.desktop", :exist?
  end
end
