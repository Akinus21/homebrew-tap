class Akspraypaint < Formula
  desc "AKSprayPaint command line utility"
  homepage "https://github.com/Akinus21/AKSprayPaint"
  url "https://github.com/Akinus21/AKSprayPaint/releases/download/v0.0.150/akspraypaint"
  sha256 "782e18bb633a2802a7f49cb8dfaf062a58d2f2bc91af61a3287d3986bb337f1b"
  version "0.0.150"
  license "MIT"

  def install
    bin.install "akspraypaint"
    system "curl -sL https://github.com/Akinus21/AKSprayPaint/releases/download/v0.0.150/matugen -o #{bin}/matugen"
    chmod "+x", "#{bin}/matugen"
  end
end
