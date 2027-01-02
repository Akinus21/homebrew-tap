class Akspraypaint < Formula
  desc "AKSprayPaint command line utility"
  homepage "https://github.com/Akinus21/AKSprayPaint"
  url "https://github.com/Akinus21/AKSprayPaint/releases/download/v0.0.155/akspraypaint"
  sha256 "fcd6574a851c63c4b5638fbf351f63979091967fa870e93977bc06389a925c38"
  version "0.0.155"
  license "MIT"

  def install
    bin.install "akspraypaint"
    system "curl -sL https://github.com/Akinus21/AKSprayPaint/releases/download/v0.0.155/matugen -o #{bin}/matugen"
    chmod "+x", "#{bin}/matugen"
  end
end
