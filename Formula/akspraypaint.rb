class Akspraypaint < Formula
  desc "AKSprayPaint command line utility"
  homepage "https://github.com/Akinus21/AKSprayPaint"
  url "https://github.com/Akinus21/AKSprayPaint/releases/download/v0.0.151/akspraypaint"
  sha256 "b4132f1e9fed0035562d813306a56fa19c4ab7194b64ce28aac9f879753820d2"
  version "0.0.151"
  license "MIT"

  def install
    bin.install "akspraypaint"
    system "curl -sL https://github.com/Akinus21/AKSprayPaint/releases/download/v0.0.151/matugen -o #{bin}/matugen"
    chmod "+x", "#{bin}/matugen"
  end
end
