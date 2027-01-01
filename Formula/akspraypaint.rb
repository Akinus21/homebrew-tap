class Akspraypaint < Formula
  desc "AKSprayPaint command line utility"
  homepage "https://github.com/Akinus21/AKSprayPaint"
  url "https://github.com/Akinus21/AKSprayPaint/releases/download/v0.0.147/akspraypaint"
  sha256 "cfb70ef3b2f70af1427480a646bd2aab09240d3d0ae1b42915525cf012e46ec6"
  version "0.0.147"
  license "MIT"

  def install
    bin.install "akspraypaint"
    system "curl -sL https://github.com/Akinus21/AKSprayPaint/releases/download/v0.0.147/matugen -o #{bin}/matugen"
    chmod "+x", "#{bin}/matugen"
  end
end
