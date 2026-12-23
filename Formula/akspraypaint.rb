class Akspraypaint < Formula
  desc "AKSprayPaint command line utility"
  homepage "https://github.com/Akinus21/AKSprayPaint"
  url "https://github.com/Akinus21/AKSprayPaint/releases/download/v0.0.142/akspraypaint"
  sha256 "01b77f6f65f8cc961f573eb6a289457ea358c35d2c05c7723a05e98641c90459"
  version "0.0.142"
  license "MIT"

  def install
    bin.install "akspraypaint"
    system "curl -sL https://github.com/Akinus21/AKSprayPaint/releases/download/v0.0.142/matugen -o #{bin}/matugen"
    chmod "+x", "#{bin}/matugen"
  end
end
