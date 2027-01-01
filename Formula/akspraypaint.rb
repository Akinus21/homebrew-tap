class Akspraypaint < Formula
  desc "AKSprayPaint command line utility"
  homepage "https://github.com/Akinus21/AKSprayPaint"
  url "https://github.com/Akinus21/AKSprayPaint/releases/download/v0.0.149/akspraypaint"
  sha256 "925242754aa189d1ac0ded732f98e842a49ac240e9cd7f36ce54b38a76349093"
  version "0.0.149"
  license "MIT"

  def install
    bin.install "akspraypaint"
    system "curl -sL https://github.com/Akinus21/AKSprayPaint/releases/download/v0.0.149/matugen -o #{bin}/matugen"
    chmod "+x", "#{bin}/matugen"
  end
end
