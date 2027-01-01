class Akspraypaint < Formula
  desc "AKSprayPaint command line utility"
  homepage "https://github.com/Akinus21/AKSprayPaint"
  url "https://github.com/Akinus21/AKSprayPaint/releases/download/v0.0.148/akspraypaint"
  sha256 "551bba90b43c76d63baffb6f46a99625c737db5b76aa4b0e102336adf6eb77fd"
  version "0.0.148"
  license "MIT"

  def install
    bin.install "akspraypaint"
    system "curl -sL https://github.com/Akinus21/AKSprayPaint/releases/download/v0.0.148/matugen -o #{bin}/matugen"
    chmod "+x", "#{bin}/matugen"
  end
end
