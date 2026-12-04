class Akclip < Formula
  desc "Command-line utility"
  homepage "https://github.com/Akinus21/akclip"
  url "https://github.com/Akinus21/akclip/releases/download/v0.1.38/akclip-v0.1.38"
  version "0.1.38"
  sha256 "417eb194a295172736594a06c84abd15463575f44f17b5398545e14dc9f45892"
  license "MIT"

  bottle do
    root_url "https://github.com/Akinus21/akclip/releases/download/v0.1.38"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "e23cc96886fe0f4cb1f7a0a41c6fd1f54ac39c3960aed32a1c97d7aa87e92777"
  end

  def install
    bin.install "akclip"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/akclip --version")
  end
end
