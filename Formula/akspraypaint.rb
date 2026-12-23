class Akspraypaint < Formula
  desc "AKSprayPaint command line utility"
  homepage "https://github.com/Akinus21/AKSprayPaint"
  url "https://github.com/Akinus21/AKSprayPaint/releases/download/v0.0.146/akspraypaint"
  sha256 "430530120a21a7e38fe018a1406dc98a322676849bbe31c48e16405470ce9e2d"
  version "0.0.146"
  license "MIT"

  def install
    bin.install "akspraypaint"
    system "curl -sL https://github.com/Akinus21/AKSprayPaint/releases/download/v0.0.146/matugen -o #{bin}/matugen"
    chmod "+x", "#{bin}/matugen"
  end
end
