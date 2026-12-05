class Apprentice < Formula
  desc "Native Linux desktop app for Muse"
  homepage "https://github.com/Akinus21/apprentice"
  version "0.0.1"
  url "https://github.com/Akinus21/apprentice/releases/download/v0.0.1/apprentice"
  sha256 "ae4a56b80f53d5f65245eb7586a291f637c2ff082ff78f5ce2925473441f726c"

  def install
    bin.install "apprentice"
  end

  test do
    assert_predicate bin/"apprentice", :executable?
  end
end
