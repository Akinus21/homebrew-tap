class Akspraypaint < Formula
  desc "AKSprayPaint command line utility"
  homepage "https://github.com/Akinus21/AKSprayPaint"
  url "https://github.com/Akinus21/AKSprayPaint/releases/download/v0.0.140/akspraypaint"
  sha256 "f8a239d76f46b27a40acd2c09c1939ddbede1106036e8b4f77c3313a3346d4fe"
  version "0.0.140"
  license "MIT"

  def install
    bin.install "akspraypaint"
    system "curl -sL https://github.com/Akinus21/AKSprayPaint/releases/download/v0.0.140/matugen -o #{bin}/matugen"
    chmod "+x", "#{bin}/matugen"
  end
end
