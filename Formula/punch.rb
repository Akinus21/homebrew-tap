class Punch < Formula
  desc "Beacon CLI"
  homepage "https://github.com/Akinus21/punch"
  url "https://github.com/Akinus21/punch/releases/download/v2381/punch"
  version "2381"
  sha256 "fb1ef69b6288e59c10c8eb638183b6b163b53002479c8108f4a66e20e2dbb198"
  license "MIT"

  def install
    bin.install "punch"
  end

  test do
    assert_match "punch", shell_output("#{bin}/punch --help")
  end
end
