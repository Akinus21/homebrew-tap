class Apprentice < Formula
  desc "Native Linux desktop app for Muse"
  homepage "https://github.com/Akinus21/apprentice"
  version "0.0.0"
  url "https://github.com/Akinus21/apprentice/releases/download/v0.0.0/apprentice"
  sha256 "cac38d434ffb7f30ff246b955c1fd85d2c0b96753d4f04ed583de6dab69c0481"

  def install
    bin.install "apprentice"
  end

  test do
    assert_predicate bin/"apprentice", :executable?
  end
end
