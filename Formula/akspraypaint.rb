class Akspraypaint < Formula
  desc "AKSprayPaint command line utility"
  homepage "https://github.com/Akinus21/AKSprayPaint"
  url "https://github.com/Akinus21/AKSprayPaint/releases/download/v0.0.139/akspraypaint"
  sha256 "b5355ee03aeb5fc480313aac94ebe1a0b725278717ffbe109745e768a4171316"
  version "0.0.139"
  license "MIT"

  def install
    bin.install "akspraypaint"
    system "curl -sL https://github.com/Akinus21/AKSprayPaint/releases/download/v0.0.139/matugen -o #{bin}/matugen"
    chmod "+x", "#{bin}/matugen"
  end
end
