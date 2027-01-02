class Akspraypaint < Formula
  desc "AKSprayPaint command line utility"
  homepage "https://github.com/Akinus21/AKSprayPaint"
  url "https://github.com/Akinus21/AKSprayPaint/releases/download/v0.0.154/akspraypaint"
  sha256 "4a132886e9236c7f3b788eda9fffc384f56be13d40a08a6d21cf215274a6fa46"
  version "0.0.154"
  license "MIT"

  def install
    bin.install "akspraypaint"
    system "curl -sL https://github.com/Akinus21/AKSprayPaint/releases/download/v0.0.154/matugen -o #{bin}/matugen"
    chmod "+x", "#{bin}/matugen"
  end
end
