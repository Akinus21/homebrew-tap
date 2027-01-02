class Akspraypaint < Formula
  desc "AKSprayPaint command line utility"
  homepage "https://github.com/Akinus21/AKSprayPaint"
  url "https://github.com/Akinus21/AKSprayPaint/releases/download/v0.0.152/akspraypaint"
  sha256 "edfaca06371a0ff205ed594a2f764a4805251f0363518ecfbfe208a6648ec8d9"
  version "0.0.152"
  license "MIT"

  def install
    bin.install "akspraypaint"
    system "curl -sL https://github.com/Akinus21/AKSprayPaint/releases/download/v0.0.152/matugen -o #{bin}/matugen"
    chmod "+x", "#{bin}/matugen"
  end
end
