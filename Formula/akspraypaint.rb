class Akspraypaint < Formula
  desc "AKSprayPaint command line utility"
  homepage "https://github.com/Akinus21/AKSprayPaint"
  url "https://github.com/Akinus21/AKSprayPaint/releases/download/v0.0.144/akspraypaint"
  sha256 "908d0bec143c2abdcdc0d3c5cfda935a11b1b6ecf9e800cfb94f2b76b90ba0b8"
  version "0.0.144"
  license "MIT"

  def install
    bin.install "akspraypaint"
    system "curl -sL https://github.com/Akinus21/AKSprayPaint/releases/download/v0.0.144/matugen -o #{bin}/matugen"
    chmod "+x", "#{bin}/matugen"
  end
end
