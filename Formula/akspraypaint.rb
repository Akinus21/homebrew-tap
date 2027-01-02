class Akspraypaint < Formula
  desc "AKSprayPaint command line utility"
  homepage "https://github.com/Akinus21/AKSprayPaint"
  url "https://github.com/Akinus21/AKSprayPaint/releases/download/v0.0.153/akspraypaint"
  sha256 "aaf9c9bbf0f2b6a25e5aa12d62bda38b0e63f46924585b21bcf4cdeee7a64189"
  version "0.0.153"
  license "MIT"

  def install
    bin.install "akspraypaint"
    system "curl -sL https://github.com/Akinus21/AKSprayPaint/releases/download/v0.0.153/matugen -o #{bin}/matugen"
    chmod "+x", "#{bin}/matugen"
  end
end
