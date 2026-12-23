class Akspraypaint < Formula
  desc "AKSprayPaint command line utility"
  homepage "https://github.com/Akinus21/AKSprayPaint"
  url "https://github.com/Akinus21/AKSprayPaint/releases/download/v0.0.141/akspraypaint"
  sha256 "0e95909a85c701622b38ad33c374a1eea5ef571e8e4ad40f59b232076d3746d2"
  version "0.0.141"
  license "MIT"

  def install
    bin.install "akspraypaint"
    system "curl -sL https://github.com/Akinus21/AKSprayPaint/releases/download/v0.0.141/matugen -o #{bin}/matugen"
    chmod "+x", "#{bin}/matugen"
  end
end
