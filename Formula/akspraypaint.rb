class Akspraypaint < Formula
  desc "AKSprayPaint command line utility"
  homepage "https://github.com/Akinus21/AKSprayPaint"
  url "https://github.com/Akinus21/AKSprayPaint/releases/download/v0.0.145/akspraypaint"
  sha256 "88de3c7ee79c7c302630153d1a9c4271313aefa7d56b2bd407ef589cf080ca6e"
  version "0.0.145"
  license "MIT"

  def install
    bin.install "akspraypaint"
    system "curl -sL https://github.com/Akinus21/AKSprayPaint/releases/download/v0.0.145/matugen -o #{bin}/matugen"
    chmod "+x", "#{bin}/matugen"
  end
end
