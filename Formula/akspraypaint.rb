class Akspraypaint < Formula
  desc "AKSprayPaint command line utility"
  homepage "https://github.com/Akinus21/AKSprayPaint"
  url "https://github.com/Akinus21/AKSprayPaint/releases/download/v0.0.143/akspraypaint"
  sha256 "999d770bbd5fb3c137c504752f0cba2855dda5df22dae02ee8c4bf0aaebd91d5"
  version "0.0.143"
  license "MIT"

  def install
    bin.install "akspraypaint"
    system "curl -sL https://github.com/Akinus21/AKSprayPaint/releases/download/v0.0.143/matugen -o #{bin}/matugen"
    chmod "+x", "#{bin}/matugen"
  end
end
