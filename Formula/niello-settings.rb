class NielloSettings < Formula
  desc "Change Niello-specific settings (authentication method) from the command line"
  homepage "https://github.com/Akinus21/niello-settings"
  version "0.1.0"
  url "https://github.com/Akinus21/niello-settings/releases/download/v0.1.0/niello-settings"
  sha256 "a556e5199a93c9550d27edb930279829212cf78b6953cd44f8599d1cb83d3ca9"
  license "MIT"

  def install
    bin.install "niello-settings"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/niello-settings --version")
  end
end
